import { readFileSync, writeFileSync, mkdirSync, existsSync } from 'node:fs';
import { dirname, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';
import { spawnSync } from 'node:child_process';
import { createHash } from 'node:crypto';

const here = dirname(fileURLToPath(import.meta.url));
const root = resolve(here, '../..');
const tools = resolve(root, '.data/tools/mermaid-cli');
const diagrams = resolve(root, 'docs/architecture');
const names = ['system-landscape', 'runtime-trust-boundary'];
const arg = process.argv[2];
if (!['--write', '--check'].includes(arg) || process.argv.length !== 3) {
  console.error('Usage: node tools/diagrams/render.mjs --write|--check');
  process.exit(2);
}
const sha = (bytes) => createHash('sha256').update(bytes).digest('hex');
const manifest = JSON.parse(readFileSync(resolve(here, 'package.json'), 'utf8'));
const expected = manifest.dependencies['@mermaid-js/mermaid-cli'];
const cliPackage = resolve(tools, 'node_modules/@mermaid-js/mermaid-cli/package.json');
if (!existsSync(cliPackage)) throw new Error('Local CLI missing. Explicitly install with node tools/diagrams/install.mjs install');
if (JSON.parse(readFileSync(cliPackage, 'utf8')).version !== expected) throw new Error('Installed CLI differs from reviewed tool manifest');
if (!readFileSync(resolve(here, 'package-lock.json')).equals(readFileSync(resolve(tools, 'package-lock.json')))) throw new Error('Installed tool lock differs; reinstall explicitly');
const browser = process.env.MERMAID_BROWSER || (process.platform === 'win32' ? 'C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe' : '');
if (!browser || !existsSync(browser)) throw new Error('Existing browser executable required. Set MERMAID_BROWSER; no automatic browser download');
const runDir = resolve(root, '.data/logs/architecture-mermaid-20261030', `render-${new Date().toISOString().replace(/[:.]/g, '-')}-${process.pid}`);
mkdirSync(runDir, { recursive: true });
const ignored = spawnSync('git', ['check-ignore', runDir], { cwd: root, encoding: 'utf8' });
if (ignored.status !== 0) throw new Error('Render output must be Git ignored');
const config = resolve(here, 'mermaid-config.json');
const browserConfig = resolve(runDir, 'puppeteer.json');
writeFileSync(browserConfig, JSON.stringify({ executablePath: browser, headless: true, userDataDir: resolve(runDir, 'browser-profile'), args: ['--disable-background-networking', '--disable-component-update', '--no-first-run', '--disable-sync'] }, null, 2));
const cli = resolve(tools, 'node_modules/@mermaid-js/mermaid-cli/src/cli.js');
const report = { mode: arg, node: process.version, cli: expected, browser, sourcePolicy: 'Only the two fixed local diagrams; no remote renderer, source upload or product page', diagrams: [] };
let passed = true;
for (const name of names) {
  const source = resolve(diagrams, `${name}.mmd`);
  const sourceBytes = readFileSync(source);
  const text = sourceBytes.toString('utf8');
  if (!/^flowchart (TB|LR)$/m.test(text) || /(?:https?:\/\/|click\s|@\{\s*icon|architecture-beta|C4Context|C4Container)/.test(text)) throw new Error(`Source outside basic local flowchart policy: ${name}`);
  const row = { name, sourceSha256: sha(sourceBytes), configSha256: sha(readFileSync(config)), formats: {} };
  for (const format of ['svg', 'png']) {
    const output = resolve(runDir, `${name}.${format}`);
    const result = spawnSync(process.execPath, [cli, '-i', source, '-o', output, '-c', config, '-p', browserConfig, '-b', 'white', '--size', '1600', '--no-font-embed', '-s', '1'], { cwd: root, encoding: 'utf8', env: { ...process.env, PUPPETEER_SKIP_DOWNLOAD: 'true' } });
    writeFileSync(resolve(runDir, `${name}.${format}.stdout.log`), result.stdout ?? '');
    writeFileSync(resolve(runDir, `${name}.${format}.stderr.log`), result.stderr ?? String(result.error ?? ''));
    if (result.status !== 0 || !existsSync(output)) throw new Error(`Actual ${format} render failed (${result.status}): ${name}; see ${runDir}`);
    const bytes = readFileSync(output);
    if (format === 'svg') {
      const svg = bytes.toString('utf8');
      if (!svg.includes('<svg') || /<script\b|<foreignObject\b|<image\b/.test(svg)) throw new Error('SVG is not the reviewed self-contained text/vector output');
      const canonical = resolve(diagrams, `${name}.svg`);
      if (arg === '--write') writeFileSync(canonical, bytes);
      const matches = existsSync(canonical) && readFileSync(canonical).equals(bytes);
      passed = passed && matches;
      row.canonicalSvgMatches = matches;
    }
    row.formats[format] = { output, bytes: bytes.length, sha256: sha(bytes) };
  }
  if (sha(readFileSync(source)) !== row.sourceSha256) throw new Error('Source changed during rendering');
  report.diagrams.push(row);
}
report.passed = passed;
writeFileSync(resolve(runDir, 'report.json'), JSON.stringify(report, null, 2));
console.log(JSON.stringify(report, null, 2));
if (!passed) process.exitCode = 1;

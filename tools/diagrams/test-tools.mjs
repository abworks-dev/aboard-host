import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync, existsSync } from 'node:fs';
import { resolve, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';
import { spawnSync } from 'node:child_process';
import { tmpdir } from 'node:os';

const here = dirname(fileURLToPath(import.meta.url));
const root = resolve(here, '../..');
const json = (file) => JSON.parse(readFileSync(resolve(here, file), 'utf8'));
const invoke = (script, args, env = {}) => spawnSync(process.execPath, [resolve(here, script), ...args], { cwd: tmpdir(), encoding: 'utf8', env: { ...process.env, ...env } });

test('CLI and complete dependency lock agree on a fixed version', () => {
  const manifest = json('package.json'); const lock = json('package-lock.json');
  assert.equal(manifest.dependencies['@mermaid-js/mermaid-cli'], '12.0.0');
  assert.equal(lock.packages['node_modules/@mermaid-js/mermaid-cli'].version, '12.0.0');
  for (const [name, pkg] of Object.entries(lock.packages)) if (name && pkg.resolved) assert.match(pkg.integrity ?? '', /^sha512-/);
});
test('render rejects absent or unsupported mode before any browser work', () => {
  for (const args of [[], ['--unexpected'], ['--check', 'extra']]) {
    const result = invoke('render.mjs', args);
    assert.equal(result.status, 2); assert.match(result.stderr, /Usage:/);
  }
});
test('installer rejects implicit install and unsupported commands', () => {
  for (const args of [[], ['--global'], ['install', 'extra']]) assert.equal(invoke('install.mjs', args).status, 2);
});
test('missing browser fails closed without automatic fallback/download', (t) => {
  if (!existsSync(resolve(root, '.data/tools/mermaid-cli/node_modules/@mermaid-js/mermaid-cli/package.json'))) return t.skip('Local CLI not installed; this integration check did not run');
  const result = invoke('render.mjs', ['--check'], { MERMAID_BROWSER: resolve(here, '__missing_browser__') });
  assert.equal(result.status, 1); assert.match(result.stderr, /Existing browser executable required/);
});
test('shared rendering configuration uses pure local deterministic SVG labels', () => {
  const config = json('mermaid-config.json');
  assert.equal(config.securityLevel, 'strict'); assert.equal(config.htmlLabels, false);
  assert.equal(config.deterministicIds, true); assert.ok(config.deterministicIDSeed);
  assert.equal(config.handDrawnSeed, 42);
});
test('both canonical sources retain plain flowcharts without external assets', () => {
  for (const name of ['system-landscape', 'runtime-trust-boundary']) {
    const text = readFileSync(resolve(root, 'docs/architecture', name + '.mmd'), 'utf8');
    assert.match(text, /^flowchart (TB|LR)$/m);
    assert.doesNotMatch(text, /https?:\/\/|architecture-beta|C4Context|C4Container|click\s/);
  }
});
test('tool scripts do not request global installs or weaken browser sandbox', () => {
  const install = readFileSync(resolve(here, 'install.mjs'), 'utf8');
  const render = readFileSync(resolve(here, 'render.mjs'), 'utf8');
  assert.match(install, /--ignore-scripts/); assert.match(install, /PUPPETEER_SKIP_DOWNLOAD/);
  assert.doesNotMatch(install, /['"]-g['"]|--global/);
  assert.doesNotMatch(render, /--no-sandbox|--disable-web-security/);
});

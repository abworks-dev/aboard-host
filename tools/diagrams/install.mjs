import { readFileSync, writeFileSync, mkdirSync, existsSync } from 'node:fs';
import { resolve, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';
import { spawnSync } from 'node:child_process';

const here = dirname(fileURLToPath(import.meta.url));
const root = resolve(here, '../..');
const dest = resolve(root, '.data/tools/mermaid-cli');
const cache = resolve(root, '.data/cache/mermaid-npm');
if (!['install', 'lock'].includes(process.argv[2]) || process.argv.length !== 3) {
  console.error('Usage: node tools/diagrams/install.mjs lock|install (network access; no global install)');
  process.exit(2);
}
const check = spawnSync('git', ['check-ignore', dest, cache], { cwd: root, encoding: 'utf8' });
if (check.status !== 0) throw new Error('Tool destination/cache must be Git ignored');
const npmCli = resolve(dirname(process.execPath), 'node_modules/npm/bin/npm-cli.js');
if (!existsSync(npmCli)) throw new Error('npm CLI not found next to this Node runtime; provide an existing Node/npm distribution, do not install globally');
const env = { ...process.env, PUPPETEER_SKIP_DOWNLOAD: 'true', PUPPETEER_SKIP_CHROMIUM_DOWNLOAD: 'true', npm_config_cache: cache };
const run = (args) => {
  const result = spawnSync(process.execPath, [npmCli, ...args, '--ignore-scripts', '--no-audit', '--no-fund'], { cwd: root, env, stdio: 'inherit' });
  if (result.error) throw result.error;
  if (result.status !== 0) process.exit(result.status ?? 1);
};
if (process.argv[2] === 'lock') {
  if (existsSync(resolve(here, 'package-lock.json'))) throw new Error('Lock already exists; updates need explicit version review');
  run(['install', '--prefix', here, '--package-lock-only']);
} else {
  const lock = JSON.parse(readFileSync(resolve(here, 'package-lock.json'), 'utf8'));
  const manifest = JSON.parse(readFileSync(resolve(here, 'package.json'), 'utf8'));
  const version = manifest.dependencies['@mermaid-js/mermaid-cli'];
  if (lock.packages['node_modules/@mermaid-js/mermaid-cli'].version !== version) throw new Error('CLI lock/version mismatch');
  mkdirSync(dest, { recursive: true });
  for (const name of ['package.json', 'package-lock.json']) writeFileSync(resolve(dest, name), readFileSync(resolve(here, name)));
  run(['ci', '--prefix', dest]);
  console.log(`Installed local CLI ${version}; dependency lifecycle scripts and browser downloads disabled. Existing browser required.`);
}

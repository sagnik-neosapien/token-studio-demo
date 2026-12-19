// Fails if web/src uses raw colours instead of tokens (generated tokens.css is exempt).
import { readdirSync, readFileSync, statSync } from 'node:fs';
import { join } from 'node:path';

const root = new URL('../src/', import.meta.url).pathname;
const banned = [
  [/#[0-9a-fA-F]{3,8}\b/, 'hex colour'],
  [/\brgba?\(/, 'rgb() colour'],
  [/\bhsla?\(/, 'hsl() colour'],
];
const problems = [];
const walk = (dir) =>
  readdirSync(dir).forEach((f) => {
    const p = join(dir, f);
    if (statSync(p).isDirectory()) return walk(p);
    if (!/\.(css|tsx?)$/.test(f) || f === 'tokens.css') return;
    readFileSync(p, 'utf-8').split('\n').forEach((line, i) => {
      for (const [re, what] of banned) if (re.test(line)) problems.push(`${p.replace(root, 'src/')}:${i + 1}  ${what}: ${line.trim()}`);
    });
  });
walk(root);
if (problems.length) {
  console.error('✘ Raw values found. Use a token (var(--…)) instead:\n' + problems.join('\n'));
  process.exit(1);
}
console.log('✔ No raw colours in web/src');

import { cpSync, rmSync, readdirSync, readFileSync, existsSync } from 'node:fs';
rmSync('public', { recursive: true, force: true });
for (const file of readdirSync('src/themes')) {
  const theme = file.replace('.json', '');
  const { group } = JSON.parse(readFileSync(`src/themes/${file}`, 'utf8'));
  for (const dir of [`assets/_${group}`, `assets/${theme}`]) {
    if (existsSync(dir)) cpSync(dir, `public/${theme}`, { recursive: true });
  }
}

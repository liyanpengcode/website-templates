import { cpSync, rmSync, readdirSync, existsSync } from 'node:fs';
rmSync('public', { recursive: true, force: true });
for (const file of readdirSync('src/themes')) {
  const theme = file.replace('.json', '');
  cpSync('assets/shared', `public/${theme}`, { recursive: true });
  if (existsSync(`assets/${theme}`)) cpSync(`assets/${theme}`, `public/${theme}`, { recursive: true });
}

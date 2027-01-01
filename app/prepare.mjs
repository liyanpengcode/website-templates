import { cpSync, rmSync, readdirSync, readFileSync, existsSync } from 'node:fs';
rmSync('public', { recursive: true, force: true });
for (const kind of readdirSync('src/themes')) {
  for (const file of readdirSync(`src/themes/${kind}`)) {
    const theme = file.replace('.json', '');
    const { group } = JSON.parse(readFileSync(`src/themes/${kind}/${file}`, 'utf8'));
    for (const name of [group ? `_${group}` : 'shared', theme]) {
      const dir = `assets/${kind}/${name}`;
      if (existsSync(dir)) cpSync(dir, `public/${kind}/${theme}`, { recursive: true });
    }
  }
}

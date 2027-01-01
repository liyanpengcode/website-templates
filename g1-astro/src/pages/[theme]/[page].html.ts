const themes = import.meta.glob('../../themes/*.json', { eager: true, import: 'default' });
const templates = import.meta.glob('../../sections/*.html', { eager: true, query: '?raw', import: 'default' });
const nameOf = (p) => p.split('/').pop().replace('.json', '');

export function getStaticPaths() {
  return Object.entries(themes).flatMap(([file, data]) =>
    Object.keys(data.pages).map((page) => ({ params: { theme: nameOf(file), page } })));
}

const render = ({ template, values, wrap, attrs: a, children }) =>
  wrap ? `<${wrap}${attrs(a)}>\n${children.map(render).join('\n')}\n</${wrap}>` :
  templates[`../../sections/${template}.html`].replace(/\{\{(\w+_\d+)\}\}/g, (m, k) => values[k] ?? m);
const attrs = (o) => Object.entries(o).map(([k, v]) => ` ${k}="${v}"`).join('');

export function GET({ params }) {
  const d = themes[`../../themes/${params.theme}.json`].pages[params.page];
  const body = d.sections.map(render).join('\n');
  const html = `<!DOCTYPE html>\n<html${attrs(d.htmlAttrs)}>\n${render(d.head)}\n<body${attrs(d.bodyAttrs)}>\n${body}\n</body>\n</html>`;
  return new Response(html, { headers: { 'Content-Type': 'text/html; charset=utf-8' } });
}

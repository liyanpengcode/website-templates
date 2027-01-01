const themes = import.meta.glob('../../../themes/*/*.json', { eager: true, import: 'default' });
const sections = import.meta.glob('../../../sections/*/*.html', { eager: true, query: '?raw', import: 'default' });

export function getStaticPaths() {
  return Object.entries(themes).flatMap(([file, data]) => {
    const [kind, name] = file.split('/').slice(-2);
    return Object.keys(data.pages).map((page) => ({ params: { kind, theme: name.replace('.json', ''), page } }));
  });
}

const attrs = (o) => Object.entries(o).map(([k, v]) => ` ${k}="${v}"`).join('');

export function GET({ params }) {
  const page = themes[`../../../themes/${params.kind}/${params.theme}.json`].pages[params.page];
  const render = ({ template, values, wrap, attrs: a, children }) =>
    wrap ? `<${wrap}${attrs(a)}>\n${children.map(render).join('\n')}\n</${wrap}>`
         : sections[`../../../sections/${params.kind}/${template}.html`].replace(/\{\{(\w+_\d+)\}\}/g, (m, k) => values[k] ?? m);
  const html = `<!DOCTYPE html>\n<html${attrs(page.htmlAttrs)}>\n${render(page.head)}\n<body${attrs(page.bodyAttrs)}>\n${page.sections.map(render).join('\n')}\n</body>\n</html>`;
  return new Response(html, { headers: { 'Content-Type': 'text/html; charset=utf-8' } });
}

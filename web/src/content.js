import yaml from 'js-yaml';
const files = import.meta.glob('./sites/*/*.yml', { eager: true, query: '?raw', import: 'default' });
export const langs = { en: 'English', zh: '中文', es: 'Español' };
export const base = import.meta.env.BASE_URL.replace(/\/$/, '');
export const load = (site, name) => yaml.load(files[`./sites/${site}/${name}.yml`]);
export const img = (file) => `${base}/img/${file}`;

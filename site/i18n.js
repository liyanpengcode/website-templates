(() => {
const rows = [["Home", "首页", "Inicio"], ["About", "关于", "Acerca de"], ["About Us", "关于我们", "Sobre nosotros"], ["Services", "服务", "Servicios"], ["Our Services", "我们的服务", "Nuestros servicios"], ["Portfolio", "作品集", "Portafolio"], ["Gallery", "图库", "Galería"], ["Pricing", "价格", "Precios"], ["Price", "价格", "Precio"], ["Blog", "博客", "Blog"], ["Contact", "联系", "Contacto"], ["Contact Us", "联系我们", "Contáctenos"], ["Team", "团队", "Equipo"], ["Our Team", "我们的团队", "Nuestro equipo"], ["Clients", "客户", "Clientes"], ["Testimonials", "客户评价", "Testimonios"], ["Features", "功能", "Funciones"], ["Products", "产品", "Productos"], ["Projects", "项目", "Proyectos"], ["Courses", "课程", "Cursos"], ["Events", "活动", "Eventos"], ["News", "新闻", "Noticias"], ["Menu", "菜单", "Menú"], ["Login", "登录", "Iniciar sesión"], ["Register", "注册", "Registrarse"], ["Read More", "阅读更多", "Leer más"], ["Learn More", "了解更多", "Saber más"], ["View More", "查看更多", "Ver más"], ["Submit", "提交", "Enviar"], ["Send", "发送", "Enviar"], ["Send Message", "发送消息", "Enviar mensaje"], ["Subscribe", "订阅", "Suscribirse"], ["Buy Now", "立即购买", "Comprar ahora"], ["Order Now", "立即订购", "Pedir ahora"], ["Sign Up", "注册", "Registrarse"], ["Download", "下载", "Descargar"], ["Name", "姓名", "Nombre"], ["Email", "邮箱", "Correo"], ["Phone", "电话", "Teléfono"], ["Subject", "主题", "Asunto"], ["Message", "留言", "Mensaje"], ["Address", "地址", "Dirección"], ["Search", "搜索", "Buscar"], ["Follow Us", "关注我们", "Síguenos"], ["Latest News", "最新消息", "Últimas noticias"], ["Who We Are", "我们是谁", "Quiénes somos"], ["What We Do", "我们做什么", "Qué hacemos"], ["Website Templates", "网站模板库", "Plantillas web"], ["All", "全部", "Todas"], ["Business", "企业", "Empresa"], ["Food & Hotels", "餐饮酒店", "Comida y hoteles"], ["Health & Beauty", "健康美容", "Salud y belleza"], ["Real Estate", "房产家居", "Inmuebles"], ["Education", "教育文化", "Educación"], ["Resume", "个人简历", "Currículum"], ["Tech & Auto", "科技汽车", "Tecnología y autos"], ["Admin", "后台管理", "Administración"], ["Multi-page", "多页", "Varias páginas"], ["One page", "单页", "Una página"], ["Industry", "行业", "Sector"], ["Standalone", "独立", "Independiente"], ["Company site", "企业官网", "Web corporativa"], ["One-page company", "企业单页", "Empresa una página"], ["Business services", "商务服务", "Servicios empresariales"], ["Consulting", "商务咨询", "Consultoría"], ["Company showcase", "公司展示", "Presentación de empresa"], ["Creative agency", "创意代理", "Agencia creativa"], ["Multipurpose", "多用途官网", "Multiuso"], ["Company portfolio", "公司作品展示", "Portafolio de empresa"], ["Restaurant site", "餐厅官网", "Web de restaurante"], ["Restaurant one-page", "餐厅单页", "Restaurante una página"], ["Fine food", "美食餐厅", "Gastronomía"], ["Coffee shop", "咖啡店", "Cafetería"], ["Hotel", "酒店", "Hotel"], ["Wellness", "健身养生", "Bienestar"], ["Beauty spa", "美容水疗", "Spa de belleza"], ["Gym", "健身房", "Gimnasio"], ["Fitness", "运动健身", "Fitness"], ["Beauty salon", "美容院", "Salón de belleza"], ["Hospital", "医院", "Hospital"], ["Real estate company", "房产公司", "Inmobiliaria"], ["Property showcase", "楼盘展示", "Proyectos inmobiliarios"], ["Developer", "地产开发", "Promotora"], ["Builder", "建筑开发", "Constructora"], ["Home sales", "房屋销售", "Venta de casas"], ["Interior design", "室内设计", "Diseño interior"], ["Home decor", "家装设计", "Decoración"], ["Renovation", "室内装修", "Reformas"], ["Training", "教育培训", "Formación"], ["School", "学校", "Escuela"], ["Music", "音乐", "Música"], ["Wedding", "婚礼", "Boda"], ["Photography", "摄影", "Fotografía"], ["IT company", "IT 公司", "Empresa TI"], ["Personal portfolio", "个人作品集", "Portafolio personal"], ["Resume page", "简历主页", "Página de CV"], ["Cloud hosting", "云主机", "Alojamiento en la nube"], ["Web hosting", "虚拟主机", "Alojamiento web"], ["Car care", "汽车养护", "Cuidado del auto"], ["Car repair", "汽车维修", "Taller mecánico"], ["Car dealer", "汽车销售", "Concesionario"], ["App landing", "App 推广", "Promoción de app"], ["Admin panel", "管理后台", "Panel de control"]];
const index = new Map();
rows.forEach((r) => r.forEach((w) => index.set(w.toLowerCase(), r)));
const col = { en: 0, zh: 1, es: 2 };
const original = new WeakMap();
let lang = 'en';
try { lang = localStorage.getItem('lang') || 'en'; } catch {}
function tr(s) {
  const count = s.match(/^共 (\d+) 个模板，点击卡片预览$/);
  if (count) return { en: `${count[1]} templates, click to preview`, es: `${count[1]} plantillas, haz clic para verlas`, zh: s }[lang];
  return s.split(' · ').map((part) => {
    const [, base, suffix] = part.match(/^(.*?)( [0-9A-B])?$/);
    const row = index.get(base.toLowerCase());
    return row ? row[col[lang]] + (suffix || '') : part;
  }).join(' · ');
}
function apply() {
  const search = document.getElementById('q');
  if (search && lang) search.placeholder = { en: 'Search templates', es: 'Buscar plantillas', zh: '搜索名称或分类' }[lang];
  const walker = document.createTreeWalker(document.body, NodeFilter.SHOW_TEXT);
  for (let n; (n = walker.nextNode());) {
    if (n.parentElement.closest('script,style,#lang')) continue;
    if (!original.has(n)) original.set(n, n.nodeValue);
    const text = original.get(n);
    const keep = lang === 'en' && !/[\u4e00-\u9fff]/.test(text);
    const next = keep ? text : text.replace(text.trim(), () => tr(text.trim()));
    if (n.nodeValue !== next) n.nodeValue = next;
  }
}
const box = document.createElement('select');
box.id = 'lang';
box.setAttribute('aria-label', 'Language');
box.style.cssText = 'position:fixed;right:12px;bottom:12px;z-index:99999;padding:6px;border-radius:8px;background:#fff;color:#111';
for (const [v, t] of [['en', 'English'], ['zh', '中文'], ['es', 'Español']]) box.add(new Option(t, v));
box.value = lang;
box.onchange = () => { lang = box.value; try { localStorage.setItem('lang', lang); } catch {} apply(); };
document.body.append(box);
apply();
new MutationObserver(apply).observe(document.body, { childList: true, subtree: true });
})();

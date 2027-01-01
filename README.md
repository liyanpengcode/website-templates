# 网站模板库

在线预览:https://liyanpengcode.github.io/website-templates/

## 目录说明

| 目录 | 内容 |
|---|---|
| `templates/multipage/` | 企业多页网站,11 个主题(餐饮、教育、汽车、房产、通用企业) |
| `templates/onepage/` | 单页推广网站,8 个主题(健身、美容、主机、通用企业) |
| `templates/industry/` | 行业主题,25 个(摄影、婚礼、医疗、酒店、音乐、简历等) |
| `templates/standalone/` | 9 个独立模板(后台管理、咖啡店、App 推广等) |
| `templates/demos/` | 2 个小示例 |
| `backend/node/` | Node.js 后端(登录、接口、MongoDB) |
| `backend/java-deploy/` | Docker 和服务器部署配置 |
| `scripts/` | `start.sh` 本地启动,`build-site.sh` 构建网站 |
| `docs/` | 文档(`old/` 是旧文档,里面的路径已过时) |

## 常用操作

- 本地启动后端和教育网站:`bash scripts/start.sh`,打开 http://localhost:4321/education/index.html
- 改某个主题的文字:编辑 `templates/<类别>/src/themes/<主题名>.json`
- 发布:推送到 `master`,GitHub Actions 自动部署

## 来源

模板来自 [learning-zone/website-templates](https://github.com/learning-zone/website-templates),版权归原作者所有。

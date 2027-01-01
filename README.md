# 网站模板库

https://liyanpengcode.github.io/website-templates/

所有模板结构相同：

    src/<行业>/<模板>/
      pages/          页面
      partials/       页眉、页脚(多页模板才有)
      files/          样式、脚本、图片
      template.json   用到的公共文件
    shared/           多个模板共用的库和字体

构建和预览：`bash scripts/build-site.sh && python3 -m http.server 8000 -d _site`

## 企业 `src/01-business/`

| 模板 | 名称 | 类型 |
|---|---|---|
| [agency](src/01-business/agency) | 创意代理 | 单页 |
| [company-01](src/01-business/company-01) | 企业官网 1 | 多页 |
| [company-02](src/01-business/company-02) | 企业官网 2 | 多页 |
| [company-03](src/01-business/company-03) | 企业官网 3 | 多页 |
| [company-04](src/01-business/company-04) | 企业官网 4 | 多页 |
| [company-05](src/01-business/company-05) | 企业官网 5 | 多页 |
| [company-06](src/01-business/company-06) | 企业官网 6 | 多页 |
| [company-07](src/01-business/company-07) | 企业单页 1 | 单页 |
| [company-08](src/01-business/company-08) | 企业单页 2 | 单页 |
| [company-09](src/01-business/company-09) | 企业单页 3 | 单页 |
| [company-10](src/01-business/company-10) | 企业单页 4 | 单页 |
| [company-11](src/01-business/company-11) | 商务服务 | 单页 |
| [company-12](src/01-business/company-12) | 公司展示 | 单页 |
| [company-portfolio](src/01-business/company-portfolio) | 公司作品展示 | 单页 |
| [consulting-01](src/01-business/consulting-01) | 商务咨询 | 单页 |
| [consulting-02](src/01-business/consulting-02) | 商务咨询 | 多页 |
| [it-company](src/01-business/it-company) | IT 公司 | 单页 |
| [multipurpose](src/01-business/multipurpose) | 多用途官网 | 单页 |

## 餐饮酒店 `src/02-food-hotel/`

| 模板 | 名称 | 类型 |
|---|---|---|
| [coffee-shop](src/02-food-hotel/coffee-shop) | 咖啡店 | 单页 |
| [hotel](src/02-food-hotel/hotel) | 酒店 | 单页 |
| [restaurant-01](src/02-food-hotel/restaurant-01) | 餐厅官网 | 多页 |
| [restaurant-02](src/02-food-hotel/restaurant-02) | 餐厅单页 | 单页 |
| [restaurant-03](src/02-food-hotel/restaurant-03) | 美食餐厅 | 单页 |

## 健康美容 `src/03-health-beauty/`

| 模板 | 名称 | 类型 |
|---|---|---|
| [beauty-salon](src/03-health-beauty/beauty-salon) | 美容院 | 单页 |
| [gym-01](src/03-health-beauty/gym-01) | 健身房 | 单页 |
| [gym-02](src/03-health-beauty/gym-02) | 运动健身 | 单页 |
| [hospital](src/03-health-beauty/hospital) | 医院 | 单页 |
| [spa](src/03-health-beauty/spa) | 美容水疗 | 单页 |
| [wellness](src/03-health-beauty/wellness) | 健身养生 | 单页 |

## 房产家居 `src/04-real-estate/`

| 模板 | 名称 | 类型 |
|---|---|---|
| [interior-01](src/04-real-estate/interior-01) | 室内设计 | 单页 |
| [interior-02](src/04-real-estate/interior-02) | 家装设计 | 多页 |
| [interior-03](src/04-real-estate/interior-03) | 室内装修 | 单页 |
| [realestate-01](src/04-real-estate/realestate-01) | 房产公司 | 多页 |
| [realestate-02](src/04-real-estate/realestate-02) | 楼盘展示 | 多页 |
| [realestate-03](src/04-real-estate/realestate-03) | 地产开发 | 多页 |
| [realestate-04](src/04-real-estate/realestate-04) | 建筑开发 | 多页 |
| [realestate-05](src/04-real-estate/realestate-05) | 房屋销售 | 单页 |

## 教育文化 `src/05-education-culture/`

| 模板 | 名称 | 类型 |
|---|---|---|
| [education](src/05-education-culture/education) | 教育培训 | 多页 |
| [music](src/05-education-culture/music) | 音乐 | 单页 |
| [photography](src/05-education-culture/photography) | 摄影 | 单页 |
| [school](src/05-education-culture/school) | 学校 | 单页 |
| [wedding](src/05-education-culture/wedding) | 婚礼 | 单页 |

## 个人简历 `src/06-resume/`

| 模板 | 名称 | 类型 |
|---|---|---|
| [portfolio](src/06-resume/portfolio) | 个人作品集 | 单页 |
| [resume-01](src/06-resume/resume-01) | 个人简历 | 单页 |
| [resume-02](src/06-resume/resume-02) | 简历主页 | 单页 |

## 科技汽车 `src/07-tech-auto/`

| 模板 | 名称 | 类型 |
|---|---|---|
| [app-landing](src/07-tech-auto/app-landing) | App 推广 | 单页 |
| [car-care](src/07-tech-auto/car-care) | 汽车养护 | 多页 |
| [car-dealer](src/07-tech-auto/car-dealer) | 汽车销售 | 单页 |
| [car-repair](src/07-tech-auto/car-repair) | 汽车维修 | 单页 |
| [cloud-hosting](src/07-tech-auto/cloud-hosting) | 云主机 | 单页 |
| [web-hosting](src/07-tech-auto/web-hosting) | 虚拟主机 | 单页 |

## 后台管理 `src/08-admin/`

| 模板 | 名称 | 类型 |
|---|---|---|
| [admin-01](src/08-admin/admin-01) | 管理后台 A | 多页 |
| [admin-02](src/08-admin/admin-02) | 管理后台 B | 多页 |

## 其他目录

`site/` 首页和语言词典，`backend/` 后端，`scripts/` 脚本，`archive/` 新设计稿（不发布）。

模板来自 [learning-zone/website-templates](https://github.com/learning-zone/website-templates)。

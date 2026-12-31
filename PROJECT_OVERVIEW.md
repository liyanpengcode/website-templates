# 教育网站全栈项目

这是一个完整的教育机构网站项目，包含前端和后端系统。

## 📁 项目结构

```
website-templates/
├── above-educational-bootstrap-responsive-template/  # 前端页面
│   ├── index.html           # 首页
│   ├── courses.html         # 课程页面
│   ├── portfolio.html       # 作品集页面
│   ├── contact.html         # 联系我们页面
│   ├── css/                 # 样式文件
│   ├── js/                  # JavaScript文件
│   └── img/                 # 图片资源
├── backend/                 # 后端API系统
│   ├── models/              # 数据模型
│   ├── routes/              # API路由
│   ├── scripts/             # 数据库脚本
│   ├── server.js            # 服务器入口
│   ├── package.json         # 依赖配置
│   └── config.env           # 环境配置
├── start.sh                 # 快速启动脚本
└── PROJECT_OVERVIEW.md      # 项目说明
```

## 🚀 快速开始

### 方法一：使用启动脚本（推荐）

```bash
# 给脚本执行权限（如果还没有）
chmod +x start.sh

# 运行启动脚本
./start.sh
```

### 方法二：手动启动

1. **启动后端服务**
   ```bash
   cd backend
   npm install
   npm run dev
   ```

2. **初始化数据库**
   ```bash
   node scripts/seedData.js
   ```

3. **启动前端服务**
   ```bash
   # 使用Python内置服务器
   python -m http.server 8000
   
   # 或者使用Live Server (VS Code扩展)
   # 或者使用其他HTTP服务器
   ```

## 🔧 系统架构

### 前端技术栈
- **HTML5** - 页面结构
- **CSS3** - 样式设计
- **Bootstrap** - 响应式框架
- **jQuery** - JavaScript库
- **FlexSlider** - 轮播图组件
- **Fancybox** - 图片灯箱效果

### 后端技术栈
- **Node.js** - 服务器运行环境
- **Express.js** - Web框架
- **MongoDB** - 数据库
- **Mongoose** - 数据库ORM
- **Express Validator** - 数据验证
- **Nodemailer** - 邮件发送

## 📊 数据模型

### 1. Course (课程)
```javascript
{
  title: String,           // 课程标题
  description: String,     // 课程描述
  category: String,        // 课程类别
  duration: String,        // 课程时长
  price: Number,          // 课程价格
  isFeatured: Boolean,    // 是否特色课程
  instructor: String,     // 讲师
  level: String,          // 难度级别
  status: String          // 状态
}
```

### 2. Portfolio (作品集)
```javascript
{
  title: String,          // 项目标题
  description: String,    // 项目描述
  category: String,       // 项目类别 (web, icon, graphic)
  image: String,          // 项目图片
  thumbnail: String,      // 缩略图
  technologies: [String], // 使用技术
  client: String,         // 客户名称
  projectUrl: String,     // 项目链接
  status: String          // 状态
}
```

### 3. Contact (联系表单)
```javascript
{
  name: String,           // 姓名
  email: String,          // 邮箱
  subject: String,        // 主题
  message: String,        // 消息内容
  status: String,         // 处理状态
  ipAddress: String,      // IP地址
  userAgent: String       // 用户代理
}
```

### 4. Slide (轮播图)
```javascript
{
  title: String,          // 标题
  subtitle: String,       // 副标题
  image: String,          // 图片路径
  order: Number,          // 排序
  buttonText: String,     // 按钮文字
  buttonUrl: String,      // 按钮链接
  status: String          // 状态
}
```

### 5. Testimonial (用户评价)
```javascript
{
  name: String,           // 姓名
  content: String,        // 评价内容
  position: String,       // 职位
  company: String,        // 公司
  rating: Number,         // 评分 (1-5)
  featured: Boolean,      // 是否特色评价
  status: String          // 状态
}
```

## 🌐 API接口

### 基础URL
```
http://localhost:3000/api
```

### 主要接口

| 接口 | 方法 | 描述 |
|------|------|------|
| `/health` | GET | 健康检查 |
| `/courses` | GET/POST | 课程管理 |
| `/courses/:id` | GET/PUT/DELETE | 单个课程操作 |
| `/portfolio` | GET/POST | 作品集管理 |
| `/portfolio/:id` | GET/PUT/DELETE | 单个作品操作 |
| `/contact` | POST | 联系表单提交 |
| `/slides` | GET/POST | 轮播图管理 |
| `/testimonials` | GET/POST | 用户评价管理 |

### 查询参数

**课程接口**
- `category` - 按类别筛选
- `featured` - 筛选特色课程 (true/false)
- `status` - 按状态筛选

**作品集接口**
- `category` - 按类别筛选 (web, icon, graphic)

**评价接口**
- `featured` - 筛选特色评价 (true/false)
- `status` - 按状态筛选

## 🎨 前端功能

### 首页 (index.html)
- ✅ 动态轮播图加载
- ✅ 特色课程展示
- ✅ 用户评价轮播
- ✅ 响应式设计

### 课程页面 (courses.html)
- ✅ 课程列表展示
- ✅ 课程详情信息
- ✅ 分类筛选功能
- ✅ 课程搜索功能

### 作品集页面 (portfolio.html)
- ✅ 作品项目展示
- ✅ 分类筛选 (Web设计、移动应用、UI设计)
- ✅ 图片灯箱效果
- ✅ 响应式网格布局

### 联系我们页面 (contact.html)
- ✅ 联系表单提交
- ✅ 表单验证
- ✅ 邮件通知
- ✅ 成功/错误提示

## 🔒 安全特性

- ✅ 输入数据验证
- ✅ SQL注入防护
- ✅ XSS攻击防护
- ✅ CORS跨域配置
- ✅ 错误信息过滤
- ✅ IP地址记录

## 📧 邮件功能

联系表单提交后会自动发送邮件通知到管理员邮箱。

### 配置邮件服务

在 `backend/config.env` 中配置：

```env
EMAIL_HOST=smtp.gmail.com
EMAIL_PORT=587
EMAIL_USER=your_email@gmail.com
EMAIL_PASS=your_app_password
```

## 🧪 测试

运行API测试：

```bash
cd backend
node test-api.js
```

## 🚀 部署建议

### 开发环境
- 使用 `npm run dev` 启动开发服务器
- 启用热重载功能
- 详细错误信息显示

### 生产环境
1. 使用PM2管理Node.js进程
2. 配置Nginx作为反向代理
3. 使用MongoDB Atlas云数据库
4. 配置SSL证书
5. 设置环境变量
6. 启用日志记录

## 📝 开发日志

### 已完成功能
- [x] 后端API架构设计
- [x] 数据库模型设计
- [x] RESTful API接口实现
- [x] 前端页面集成
- [x] 数据验证和错误处理
- [x] 邮件通知功能
- [x] 示例数据初始化
- [x] API测试脚本

### 未来扩展功能
- [ ] 用户认证系统
- [ ] 管理员后台
- [ ] 文件上传功能
- [ ] 搜索功能增强
- [ ] 多语言支持
- [ ] 移动端优化
- [ ] 性能监控
- [ ] 缓存机制

## 🤝 贡献指南

1. Fork 项目
2. 创建功能分支
3. 提交更改
4. 推送到分支
5. 创建Pull Request

## 📄 许可证

MIT License - 详见 LICENSE 文件

## 📞 技术支持

如有问题，请通过以下方式联系：

- 邮箱：your_email@example.com
- 项目Issues：在GitHub上提交问题
- 文档：查看 `backend/README.md`

---

**🎉 项目已完成！现在您可以运行 `./start.sh` 来启动整个系统。**

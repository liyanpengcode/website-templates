# Education Website Backend API

这是一个为教育机构网站设计的后端API系统，基于Node.js + Express + MongoDB构建。

## 功能特性

- 📚 **课程管理** - 完整的CRUD操作，支持课程分类和特色课程标记
- 🎨 **作品集管理** - 项目展示，支持分类筛选和图片管理
- 📧 **联系表单** - 表单提交和邮件通知功能
- 🎯 **轮播图管理** - 首页轮播图内容管理
- 💬 **用户评价** - 客户评价管理系统
- 🔒 **数据验证** - 完整的输入验证和错误处理
- 📧 **邮件集成** - 自动邮件通知功能

## 技术栈

- **Node.js** - 服务器运行环境
- **Express.js** - Web框架
- **MongoDB** - 数据库
- **Mongoose** - MongoDB对象建模
- **Express Validator** - 数据验证
- **Nodemailer** - 邮件发送
- **Multer** - 文件上传处理

## 安装和运行

### 1. 安装依赖

```bash
cd backend
npm install
```

### 2. 环境配置

复制 `config.env` 文件并根据需要修改配置：

```bash
# 数据库配置
MONGODB_URI=mongodb://localhost:27017/education_website

# 服务器配置
PORT=3000
NODE_ENV=development

# JWT密钥
JWT_SECRET=your_jwt_secret_key_here

# 邮件配置（用于联系表单）
EMAIL_HOST=smtp.gmail.com
EMAIL_PORT=587
EMAIL_USER=your_email@gmail.com
EMAIL_PASS=your_app_password
```

### 3. 启动MongoDB

确保MongoDB服务正在运行：

```bash
# macOS (使用Homebrew)
brew services start mongodb-community

# 或者直接运行
mongod
```

### 4. 初始化数据

运行数据初始化脚本：

```bash
node scripts/seedData.js
```

### 5. 启动服务器

```bash
# 开发模式
npm run dev

# 生产模式
npm start
```

服务器将在 `http://localhost:3000` 启动

## API接口文档

### 健康检查
- `GET /api/health` - 检查API状态

### 课程管理
- `GET /api/courses` - 获取所有课程
- `GET /api/courses/:id` - 获取单个课程
- `POST /api/courses` - 创建新课程
- `PUT /api/courses/:id` - 更新课程
- `DELETE /api/courses/:id` - 删除课程

**查询参数：**
- `category` - 按类别筛选
- `featured` - 筛选特色课程 (true/false)
- `status` - 按状态筛选 (默认: Active)

### 作品集管理
- `GET /api/portfolio` - 获取所有作品
- `GET /api/portfolio/:id` - 获取单个作品
- `POST /api/portfolio` - 添加新作品
- `PUT /api/portfolio/:id` - 更新作品
- `DELETE /api/portfolio/:id` - 删除作品

**查询参数：**
- `category` - 按类别筛选 (web, icon, graphic)

### 联系表单
- `POST /api/contact` - 提交联系表单
- `GET /api/contact` - 获取所有联系表单（管理员）
- `PUT /api/contact/:id` - 更新联系状态（管理员）

### 轮播图管理
- `GET /api/slides` - 获取所有轮播图
- `GET /api/slides/:id` - 获取单个轮播图
- `POST /api/slides` - 添加新轮播图
- `PUT /api/slides/:id` - 更新轮播图
- `DELETE /api/slides/:id` - 删除轮播图
- `PUT /api/slides/reorder` - 重新排序轮播图

### 用户评价
- `GET /api/testimonials` - 获取所有评价
- `GET /api/testimonials/:id` - 获取单个评价
- `POST /api/testimonials` - 添加新评价
- `PUT /api/testimonials/:id` - 更新评价
- `DELETE /api/testimonials/:id` - 删除评价

**查询参数：**
- `featured` - 筛选特色评价 (true/false)
- `status` - 按状态筛选 (默认: Active)

## 数据模型

### Course (课程)
```javascript
{
  title: String,           // 课程标题
  description: String,     // 课程描述
  category: String,        // 课程类别
  duration: String,        // 课程时长
  price: Number,          // 课程价格
  image: String,          // 课程图片
  isFeatured: Boolean,    // 是否特色课程
  instructor: String,     // 讲师
  level: String,          // 难度级别
  status: String          // 状态
}
```

### Portfolio (作品集)
```javascript
{
  title: String,          // 项目标题
  description: String,    // 项目描述
  category: String,       // 项目类别
  image: String,          // 项目图片
  thumbnail: String,      // 缩略图
  technologies: [String], // 使用技术
  client: String,         // 客户名称
  projectUrl: String,     // 项目链接
  status: String          // 状态
}
```

### Contact (联系表单)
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

## 错误处理

API使用统一的错误响应格式：

```javascript
{
  success: false,
  message: "错误描述",
  errors: [] // 详细错误信息（开发环境）
}
```

## 文件上传

文件上传功能已集成，支持图片上传到 `uploads/` 目录。

## 邮件通知

联系表单提交后会自动发送邮件通知到管理员邮箱。

## 开发工具

- `npm run dev` - 开发模式（自动重启）
- `npm start` - 生产模式
- `npm test` - 运行测试

## 部署建议

1. 使用PM2管理Node.js进程
2. 配置Nginx作为反向代理
3. 使用MongoDB Atlas作为云数据库
4. 配置SSL证书
5. 设置环境变量

## 许可证

MIT License

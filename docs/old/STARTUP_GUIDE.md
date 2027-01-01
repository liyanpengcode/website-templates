# 🚀 教育网站启动指南

## 当前状态

✅ **已完成设置：**
- Node.js v20.11.0 已安装
- npm 10.2.4 已安装  
- 后端系统完整创建
- 前端页面已集成API
- 所有文件结构完整

❌ **需要解决：**
- MongoDB 数据库未安装

## 解决方案

### 方案一：安装 MongoDB（推荐）

#### macOS 快速安装
```bash
# 安装 Homebrew（如果还没有）
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# 安装 MongoDB
brew tap mongodb/brew
brew install mongodb-community

# 启动 MongoDB 服务
brew services start mongodb-community
```

#### 验证安装
```bash
# 检查服务状态
brew services list | grep mongodb

# 测试连接
mongosh
```

### 方案二：使用 MongoDB Atlas（云数据库）

1. 访问 https://www.mongodb.com/atlas
2. 创建免费账号
3. 创建免费集群（M0）
4. 获取连接字符串
5. 更新 `backend/config.env` 文件：
   ```env
   MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/education_website
   ```

### 方案三：使用简化启动（仅前端）

如果暂时不想安装MongoDB，可以运行简化版启动脚本：

```bash
./start-simple.sh
```

这将启动后端服务器，但数据库操作会失败。前端页面仍可正常显示，只是无法提交表单或加载动态数据。

## 完整启动步骤

### 1. 安装 MongoDB
选择上述任一方案安装MongoDB。

### 2. 启动系统
```bash
# 完整启动（需要MongoDB）
./start.sh

# 或者手动启动
cd backend
npm run dev
```

### 3. 初始化数据库
```bash
cd backend
node scripts/seedData.js
```

### 4. 启动前端
使用任何HTTP服务器打开前端页面：
```bash
# 使用Python内置服务器
python -m http.server 8000

# 然后访问
# http://localhost:8000/above-educational-bootstrap-responsive-template/
```

## 验证系统运行

### 检查系统状态
```bash
./check-status.sh
```

### 测试API接口
```bash
# 健康检查
curl http://localhost:3000/api/health

# 获取课程数据
curl http://localhost:3000/api/courses

# 获取作品集数据
curl http://localhost:3000/api/portfolio
```

### 测试前端功能
1. 打开首页：查看轮播图、课程、评价是否正常加载
2. 打开课程页面：查看课程列表是否显示
3. 打开作品集页面：查看项目展示和筛选功能
4. 打开联系页面：测试表单提交功能

## 故障排除

### 问题1：MongoDB连接失败
**错误信息：** `connect ECONNREFUSED 127.0.0.1:27017`

**解决方案：**
```bash
# macOS
brew services start mongodb-community

# Linux
sudo systemctl start mongod

# Windows
net start MongoDB
```

### 问题2：后端服务器启动失败
**解决方案：**
```bash
cd backend
npm install  # 重新安装依赖
npm run dev  # 启动服务器
```

### 问题3：前端页面无法加载数据
**解决方案：**
1. 确认后端服务器运行在 http://localhost:3000
2. 确认MongoDB服务正在运行
3. 确认数据库已初始化：`node scripts/seedData.js`
4. 检查浏览器控制台是否有错误信息

### 问题4：联系表单提交失败
**解决方案：**
1. 确认后端服务器运行
2. 确认MongoDB连接正常
3. 检查网络连接
4. 查看后端服务器日志

## 项目文件说明

```
website-templates/
├── backend/                    # 后端API系统
│   ├── models/                # 数据模型
│   ├── routes/                # API路由
│   ├── scripts/               # 数据库脚本
│   ├── server.js              # 服务器入口
│   └── package.json           # 依赖配置
├── above-educational-bootstrap-responsive-template/  # 前端页面
│   ├── index.html             # 首页（已集成API）
│   ├── courses.html           # 课程页面（已集成API）
│   ├── portfolio.html         # 作品集页面（已集成API）
│   └── contact.html           # 联系我们页面（已集成API）
├── start.sh                   # 完整启动脚本
├── start-simple.sh            # 简化启动脚本
├── check-status.sh            # 状态检查脚本
├── MONGODB_SETUP.md           # MongoDB安装指南
└── PROJECT_OVERVIEW.md        # 项目详细说明
```

## API接口列表

- `GET /api/health` - 健康检查
- `GET /api/courses` - 获取课程列表
- `POST /api/courses` - 创建新课程
- `GET /api/portfolio` - 获取作品集
- `POST /api/portfolio` - 添加新作品
- `POST /api/contact` - 提交联系表单
- `GET /api/slides` - 获取轮播图
- `GET /api/testimonials` - 获取用户评价

## 下一步

系统启动成功后，您可以：

1. **自定义内容**：修改 `backend/scripts/seedData.js` 中的示例数据
2. **添加功能**：在现有API基础上扩展新功能
3. **部署上线**：使用PM2、Nginx等工具部署到生产环境
4. **前端优化**：添加更多交互功能和样式优化

## 需要帮助？

如果遇到问题：

1. 运行 `./check-status.sh` 检查系统状态
2. 查看 `MONGODB_SETUP.md` 了解MongoDB安装详情
3. 查看 `PROJECT_OVERVIEW.md` 了解项目架构
4. 检查后端服务器日志获取详细错误信息

---

**🎉 项目已完成！现在只需要安装MongoDB即可启动完整系统。**

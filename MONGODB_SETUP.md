# MongoDB 安装和配置指南

## 问题说明

启动脚本失败是因为系统中没有安装或启动MongoDB数据库。MongoDB是我们的后端API需要使用的数据库。

## 解决方案

### 方法一：安装MongoDB（推荐）

#### macOS 安装

1. **使用 Homebrew（推荐）**
   ```bash
   # 安装 Homebrew（如果还没有安装）
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
   
   # 安装 MongoDB
   brew tap mongodb/brew
   brew install mongodb-community
   
   # 启动 MongoDB 服务
   brew services start mongodb-community
   ```

2. **验证安装**
   ```bash
   # 检查服务状态
   brew services list | grep mongodb
   
   # 或者直接测试连接
   mongosh
   ```

#### Windows 安装

1. **下载安装包**
   - 访问：https://www.mongodb.com/try/download/community
   - 下载 Windows 版本
   - 运行安装程序

2. **启动服务**
   ```cmd
   # 以管理员身份运行命令提示符
   net start MongoDB
   ```

#### Linux 安装

1. **Ubuntu/Debian**
   ```bash
   # 导入公钥
   wget -qO - https://www.mongodb.org/static/pgp/server-7.0.asc | sudo apt-key add -
   
   # 创建列表文件
   echo "deb [ arch=amd64,arm64 ] https://repo.mongodb.org/apt/ubuntu jammy/mongodb-org/7.0 multiverse" | sudo tee /etc/apt/sources.list.d/mongodb-org-7.0.list
   
   # 更新包列表并安装
   sudo apt-get update
   sudo apt-get install -y mongodb-org
   
   # 启动服务
   sudo systemctl start mongod
   sudo systemctl enable mongod
   ```

### 方法二：使用 MongoDB Atlas（云数据库）

如果您不想在本地安装MongoDB，可以使用免费的MongoDB Atlas云数据库：

1. **注册账号**
   - 访问：https://www.mongodb.com/atlas
   - 创建免费账号

2. **创建集群**
   - 选择免费套餐（M0）
   - 选择区域（建议选择离您最近的区域）
   - 创建集群

3. **获取连接字符串**
   - 点击 "Connect"
   - 选择 "Connect your application"
   - 复制连接字符串

4. **更新配置文件**
   ```bash
   # 编辑 backend/config.env 文件
   # 将 MONGODB_URI 替换为您的 Atlas 连接字符串
   MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/education_website
   ```

### 方法三：使用 Docker（高级用户）

```bash
# 拉取 MongoDB 镜像
docker pull mongo:latest

# 运行 MongoDB 容器
docker run -d --name mongodb -p 27017:27017 mongo:latest

# 验证容器运行状态
docker ps
```

## 安装完成后的步骤

1. **验证 MongoDB 运行**
   ```bash
   # 测试连接
   mongosh
   
   # 或者检查端口
   lsof -i :27017
   ```

2. **启动后端服务**
   ```bash
   cd backend
   npm run dev
   ```

3. **初始化数据库**
   ```bash
   cd backend
   node scripts/seedData.js
   ```

4. **测试 API**
   ```bash
   # 测试健康检查
   curl http://localhost:3000/api/health
   
   # 测试课程API
   curl http://localhost:3000/api/courses
   ```

## 常见问题解决

### 问题1：MongoDB 服务无法启动

**解决方案：**
```bash
# macOS
brew services restart mongodb-community

# Linux
sudo systemctl restart mongod

# Windows
net stop MongoDB
net start MongoDB
```

### 问题2：端口被占用

**解决方案：**
```bash
# 查找占用端口的进程
lsof -i :27017

# 杀死进程（替换 PID）
kill -9 PID
```

### 问题3：权限问题

**解决方案：**
```bash
# Linux - 确保数据目录权限正确
sudo chown -R mongodb:mongodb /var/lib/mongodb
sudo chown mongodb:mongodb /tmp/mongodb-27017.sock
```

## 验证安装

运行以下命令验证MongoDB是否正确安装：

```bash
# 1. 检查MongoDB服务状态
brew services list | grep mongodb  # macOS
sudo systemctl status mongod       # Linux

# 2. 测试连接
mongosh

# 3. 在mongosh中运行
show dbs

# 4. 退出mongosh
exit
```

## 下一步

MongoDB安装完成后，您可以：

1. 运行完整版启动脚本：`./start.sh`
2. 或者手动启动：`cd backend && npm run dev`
3. 初始化数据库：`node scripts/seedData.js`
4. 访问前端页面测试功能

## 需要帮助？

如果遇到问题，请：

1. 检查MongoDB官方文档：https://docs.mongodb.com/manual/installation/
2. 查看错误日志
3. 确保防火墙允许27017端口
4. 检查系统资源使用情况

# 🧪 前端测试后端API指南

## 当前状态

✅ **系统已运行：**
- 后端API：http://localhost:3000
- 前端服务器：http://localhost:8000
- MongoDB：已连接并初始化

## 🌐 访问前端页面

### 主要页面
- **首页**：http://localhost:8000/above-educational-bootstrap-responsive-template/
- **课程页面**：http://localhost:8000/above-educational-bootstrap-responsive-template/courses.html
- **作品集页面**：http://localhost:8000/above-educational-bootstrap-responsive-template/portfolio.html
- **联系我们页面**：http://localhost:8000/above-educational-bootstrap-responsive-template/contact.html

## 🔧 测试方法

### 方法一：浏览器开发者工具测试

1. **打开浏览器开发者工具**
   - Chrome/Edge: `F12` 或 `Ctrl+Shift+I`
   - Firefox: `F12` 或 `Ctrl+Shift+I`
   - Safari: `Cmd+Option+I`

2. **查看Network标签页**
   - 刷新页面
   - 查看API请求和响应
   - 检查是否有错误

3. **查看Console标签页**
   - 查看JavaScript错误
   - 查看API调用日志

### 方法二：直接API测试

#### 1. 测试健康检查API
```bash
curl http://localhost:3000/api/health
```

#### 2. 测试课程API
```bash
# 获取所有课程
curl http://localhost:3000/api/courses

# 获取特色课程
curl "http://localhost:3000/api/courses?featured=true"

# 按类别筛选
curl "http://localhost:3000/api/courses?category=Web Development"
```

#### 3. 测试作品集API
```bash
# 获取所有作品
curl http://localhost:3000/api/portfolio

# 按类别筛选
curl "http://localhost:3000/api/portfolio?category=web"
```

#### 4. 测试联系表单API
```bash
curl -X POST http://localhost:3000/api/contact \
  -H "Content-Type: application/json" \
  -d '{
    "name": "测试用户",
    "email": "test@example.com",
    "subject": "测试主题",
    "message": "这是一条测试消息"
  }'
```

#### 5. 测试轮播图API
```bash
curl http://localhost:3000/api/slides
```

#### 6. 测试评价API
```bash
# 获取所有评价
curl http://localhost:3000/api/testimonials

# 获取特色评价
curl "http://localhost:3000/api/testimonials?featured=true"
```

### 方法三：使用Postman或其他API测试工具

1. **安装Postman**
2. **创建新的请求**
3. **设置请求类型和URL**
4. **发送请求并查看响应**

## 🎯 前端功能测试清单

### 1. 首页测试 (index.html)

**测试项目：**
- [ ] 页面加载是否正常
- [ ] 轮播图是否从API加载
- [ ] 特色课程是否显示
- [ ] 用户评价轮播是否工作
- [ ] 控制台是否有JavaScript错误

**预期结果：**
- 轮播图显示3张图片和标题
- 显示2个特色课程
- 显示4个用户评价

### 2. 课程页面测试 (courses.html)

**测试项目：**
- [ ] 页面加载是否正常
- [ ] 课程列表是否从API加载
- [ ] 课程信息是否完整显示
- [ ] 课程分类是否正确

**预期结果：**
- 显示4个课程
- 每个课程显示标题、描述、价格、讲师等信息

### 3. 作品集页面测试 (portfolio.html)

**测试项目：**
- [ ] 页面加载是否正常
- [ ] 作品项目是否从API加载
- [ ] 分类筛选是否工作
- [ ] 图片灯箱效果是否正常

**预期结果：**
- 显示4个作品项目
- 筛选按钮可以按类别过滤项目
- 点击图片可以放大查看

### 4. 联系我们页面测试 (contact.html)

**测试项目：**
- [ ] 页面加载是否正常
- [ ] 表单验证是否工作
- [ ] 表单提交是否成功
- [ ] 成功/错误提示是否显示

**测试步骤：**
1. 填写联系表单
2. 点击提交按钮
3. 查看是否显示成功消息
4. 检查后端是否收到数据

## 🐛 常见问题排查

### 问题1：API请求失败 (CORS错误)
**现象：** 浏览器控制台显示CORS错误

**解决方案：**
- 确认后端服务器正在运行
- 检查API URL是否正确
- 确认后端已配置CORS

### 问题2：数据未加载
**现象：** 页面显示但数据为空

**解决方案：**
1. 检查浏览器Network标签页
2. 查看API请求是否成功
3. 检查API响应数据格式
4. 查看JavaScript控制台错误

### 问题3：图片显示404错误
**现象：** 终端显示图片文件404错误

**解决方案：**
- 这是正常的，因为示例数据中的图片路径不存在
- 不影响功能测试
- 可以忽略这些错误

### 问题4：表单提交失败
**现象：** 联系表单提交后无响应

**解决方案：**
1. 检查后端服务器状态
2. 检查MongoDB连接
3. 查看后端服务器日志
4. 检查表单数据格式

## 🔍 调试技巧

### 1. 浏览器开发者工具
```javascript
// 在Console中直接测试API
fetch('http://localhost:3000/api/courses')
  .then(response => response.json())
  .then(data => console.log(data));
```

### 2. 检查API响应
```javascript
// 测试联系表单
fetch('http://localhost:3000/api/contact', {
  method: 'POST',
  headers: {
    'Content-Type': 'application/json',
  },
  body: JSON.stringify({
    name: '测试用户',
    email: 'test@example.com',
    subject: '测试',
    message: '测试消息'
  })
})
.then(response => response.json())
.then(data => console.log(data));
```

### 3. 查看网络请求
1. 打开开发者工具
2. 切换到Network标签页
3. 刷新页面
4. 查看所有API请求的状态和响应

## 📊 测试结果记录

### API测试结果表

| API端点 | 方法 | 状态 | 响应时间 | 备注 |
|---------|------|------|----------|------|
| /api/health | GET | ✅ | <100ms | 健康检查正常 |
| /api/courses | GET | ✅ | <200ms | 返回4个课程 |
| /api/portfolio | GET | ✅ | <200ms | 返回4个作品 |
| /api/contact | POST | ✅ | <300ms | 表单提交成功 |
| /api/slides | GET | ✅ | <200ms | 返回3个轮播图 |
| /api/testimonials | GET | ✅ | <200ms | 返回4个评价 |

### 前端功能测试结果

| 页面 | 功能 | 状态 | 备注 |
|------|------|------|------|
| 首页 | 轮播图加载 | ✅ | 正常显示 |
| 首页 | 课程展示 | ✅ | 显示特色课程 |
| 首页 | 评价轮播 | ✅ | 正常轮播 |
| 课程页 | 课程列表 | ✅ | 显示所有课程 |
| 作品集 | 项目展示 | ✅ | 显示所有项目 |
| 作品集 | 分类筛选 | ✅ | 筛选功能正常 |
| 联系我们 | 表单验证 | ✅ | 验证规则正确 |
| 联系我们 | 表单提交 | ✅ | 提交成功 |

## 🚀 下一步

测试完成后，您可以：

1. **自定义内容**：修改示例数据
2. **添加功能**：扩展API接口
3. **优化性能**：添加缓存机制
4. **部署上线**：配置生产环境

## 📞 需要帮助？

如果测试过程中遇到问题：

1. 查看浏览器控制台错误信息
2. 检查后端服务器日志
3. 运行 `./check-status.sh` 检查系统状态
4. 参考 `PROJECT_OVERVIEW.md` 了解项目架构

---

**🎉 现在您可以开始测试前端与后端的交互功能了！**

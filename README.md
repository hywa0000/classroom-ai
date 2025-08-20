# Classroom-AI 课堂教学AI聊天网页

## 项目简介

Classroom-AI 是一个专为高中课堂教学设计的AI聊天网页应用，集成Google Gemini 2.5 Pro模型，为老师和学生提供智能化的教学辅助工具。

## 核心功能

### 🤖 AI聊天对话
- 接入Gemini 2.5 Pro模型
- 支持文本、图片、文档等多模态输入
- 实时流式响应
- 智能上下文理解

### ✏️ 提示词工程
- 自定义提示词模板管理
- 可视化提示词编辑器
- 教学场景预设模板
- 提示词效果预览和版本控制

### 📚 知识库管理
- 支持多种文档格式上传（PDF、Word、TXT等）
- 智能文档解析和向量化存储
- 知识库搜索和检索
- 基于知识库的上下文对话

### 👥 课堂管理
- 老师/学生角色权限管理
- 对话历史记录和导出
- 使用统计和分析报告
- 内容安全过滤和监控

## 技术架构

### 前端技术栈
- **框架**: React 18 + TypeScript
- **构建工具**: Vite
- **UI组件库**: Ant Design
- **状态管理**: Zustand
- **样式方案**: Tailwind CSS
- **HTTP客户端**: Axios

### 后端技术栈
- **运行时**: Node.js
- **Web框架**: Express.js
- **数据库**: SQLite (开发) / PostgreSQL (生产)
- **文件处理**: Multer + PDF解析库
- **认证**: JWT
- **API集成**: Google Gemini API

## 快速开始

### 前置要求
- Node.js >= 18.0.0
- npm >= 8.0.0
- Google Gemini API密钥

### 1. 获取API密钥
访问 [Google AI Studio](https://aistudio.google.com/apikey) 获取免费的Gemini API密钥

### 2. 克隆项目
```bash
git clone <repository-url>
cd Classroom-AI
```

### 3. 安装依赖
```bash
# 安装前端依赖
cd frontend
npm install

# 安装后端依赖
cd ../backend
npm install
```

### 4. 配置环境变量
```bash
# 在backend目录下创建.env文件
cp .env.example .env
# 编辑.env文件，添加你的Gemini API密钥
```

### 5. 启动开发服务器
```bash
# 启动后端服务 (端口3001)
cd backend
npm run dev

# 启动前端服务 (端口5173)
cd frontend
npm run dev
```

### 6. 访问应用
打开浏览器访问 `http://localhost:5173`

## 项目结构

```
Classroom-AI/
├── frontend/                 # React前端应用
│   ├── src/
│   │   ├── components/      # 可复用组件
│   │   │   ├── Chat/       # 聊天相关组件
│   │   │   ├── PromptEditor/ # 提示词编辑器
│   │   │   ├── KnowledgeBase/ # 知识库组件
│   │   │   └── Common/     # 通用组件
│   │   ├── pages/          # 页面组件
│   │   ├── hooks/          # 自定义hooks
│   │   ├── services/       # API服务
│   │   ├── store/          # 状态管理
│   │   └── utils/          # 工具函数
│   ├── public/
│   └── package.json
├── backend/                 # Node.js后端
│   ├── src/
│   │   ├── controllers/    # 控制器
│   │   ├── services/       # 业务逻辑
│   │   ├── models/         # 数据模型
│   │   ├── middleware/     # 中间件
│   │   ├── routes/         # 路由
│   │   └── utils/          # 工具函数
│   ├── uploads/            # 文件上传目录
│   ├── database/           # 数据库文件
│   └── package.json
├── docs/                   # 项目文档
├── memory-bank/            # 项目记忆库
└── README.md
```

## API文档

### Gemini API集成
- **模型**: gemini-2.5-pro
- **输入支持**: 文本、图像、视频、音频、PDF
- **最大输入**: 1,048,576 tokens
- **最大输出**: 65,535 tokens
- **免费配额**: 100次请求/天

### 主要API端点
- `POST /api/chat` - 发送聊天消息
- `GET /api/chat/history` - 获取聊天历史
- `POST /api/prompts` - 创建提示词模板
- `GET /api/prompts` - 获取提示词列表
- `POST /api/knowledge/upload` - 上传知识库文档
- `GET /api/knowledge/search` - 搜索知识库

## 开发指南

### 环境配置
1. 复制 `.env.example` 为 `.env`
2. 配置必要的环境变量
3. 确保API密钥安全存储

### 代码规范
- 使用TypeScript进行类型检查
- 遵循ESLint和Prettier配置
- 组件采用函数式编程
- 使用自定义hooks封装逻辑

### 测试
```bash
# 运行前端测试
cd frontend && npm test

# 运行后端测试
cd backend && npm test
```

## 部署

### 开发环境
- 前端: `npm run dev` (Vite开发服务器)
- 后端: `npm run dev` (nodemon热重载)

### 生产环境
- 前端: `npm run build` → 部署到Vercel/Netlify
- 后端: `npm start` → 部署到Railway/Render

## 贡献指南

1. Fork项目
2. 创建功能分支
3. 提交更改
4. 推送到分支
5. 创建Pull Request

## 许可证

MIT License

## 联系方式

如有问题或建议，请创建Issue或联系项目维护者。

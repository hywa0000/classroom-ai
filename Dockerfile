# 多阶段构建 Dockerfile
FROM node:18-alpine AS frontend-build

# 构建前端
WORKDIR /app/frontend
COPY frontend/package*.json ./
RUN npm install
COPY frontend/ ./
RUN npm run build

# 后端运行环境
FROM node:18-alpine AS backend

WORKDIR /app
COPY backend/package*.json ./
RUN npm install --production

COPY backend/ ./
COPY --from=frontend-build /app/frontend/dist ./public

EXPOSE 3001

CMD ["node", "src/index.js"]

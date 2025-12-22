FROM node:20-alpine

# 设置工作目录，后续命令将在此目录执行
WORKDIR /cs-cms-app

# 复制 package 文件
COPY package*.json ./

# 安装所有依赖（包括 devDependencies，构建需要 TypeScript）
RUN npm ci

# 复制项目文件
COPY . .

# 构建项目
RUN npm run build

# 移除开发依赖，减小镜像体积
RUN npm prune --production

# 暴露端口
EXPOSE 1337

# 启动应用
CMD ["npm", "run", "start"]
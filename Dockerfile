# 使用 bun 官方镜像作为构建阶段
FROM oven/bun:1.3.8 AS builder

# 如果项目脚本（如 nx 或 copyDist.js）显式使用 node 命令，推荐安装 nodejs
# 也可以尝试使用 bun 的 node 兼容模式，但安装 node 更稳妥
RUN apt-get update && apt-get install -y curl && \
    curl -fsSL https://deb.nodesource.com/setup_20.x | bash - && \
    apt-get install -y nodejs

# 设置工作目录
WORKDIR /app

# 复制依赖文件并安装
# 注意：nx 依赖于这些文件
COPY package.json bun.lock ./
COPY packages/packages.json ./packages/
# 由于 nx monorepo 结构，拷贝所有 package.json 可能比较繁琐，直接全拷也可以，但为了层缓存推荐只拷 package 相关
# 简单起见，先全量拷贝进行构建
COPY . .

# 安装依赖
RUN bun install --frozen-lockfile

# 构建项目
# 这里的构建流程参考了 .github/workflows/ci.yml
RUN bun run build
RUN bun run doc
RUN bun run pre-serve

# 使用 nginx 镜像作为运行阶段
FROM nginx:alpine

# 复制构建产物到 nginx 目录
# 根据 ci.yml，产物位于 packages/examples/public/
COPY --from=builder /app/packages/examples/public/ /usr/share/nginx/html/

# 暴露端口
EXPOSE 80

# 启动 nginx
CMD ["nginx", "-g", "daemon off;"]

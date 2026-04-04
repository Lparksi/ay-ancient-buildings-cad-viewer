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
COPY package.json bun.lock ./

# 全量拷贝进行构建 (依赖 .dockerignore 过滤)
COPY . .

# 安装依赖
RUN bun install --frozen-lockfile

# 构建项目
# 这里的构建流程参考了 .github/workflows/ci.yml
# 禁用 Nx Daemon 并设置内存限制，限制并行数以防止在 CI 环境中卡死
RUN NX_DAEMON=false NODE_OPTIONS="--max-old-space-size=4096" bun run build --parallel=2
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

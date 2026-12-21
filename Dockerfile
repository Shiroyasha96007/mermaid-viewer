# Stage 1: 下載 mermaid（把 CDN 內建進 image，server 不用連外網）
FROM node:22-alpine AS deps
WORKDIR /build
RUN npm install --no-audit --no-fund mermaid@11

# Stage 2: 用 nginx 提供靜態檔
FROM nginx:1.27-alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY index.html /usr/share/nginx/html/index.html
COPY --from=deps /build/node_modules/mermaid/dist /usr/share/nginx/html/vendor/mermaid
EXPOSE 80

# ビルド用ステージ
FROM node:22-alpine AS builder

WORKDIR /app

# 依存関係のインストール
COPY package*.json ./
RUN npm ci

# ソースコードをコピーしてビルド
COPY . .
RUN npm run build

# 起動用ステージ
FROM node:22-alpine

WORKDIR /app

# http-serverをインストール
RUN npm install -g http-server

# ビルドステージから成果物をコピー
COPY --from=builder /app/dist ./dist

EXPOSE 8080

# http-serverで起動
CMD ["http-server", "dist", "-p", "8080"]

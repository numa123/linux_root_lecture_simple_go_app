# Go言語とAlpine Linux（超軽量なLinux）の入ったベースイメージを使用
FROM golang:1.21-alpine

# 作業ディレクトリを /app に設定（ここにファイルを置いて作業する）
WORKDIR /app

# 現在のディレクトリ（ソースコードなど）をコンテナの /app にコピー
COPY . .

# Goのビルドコマンド。main.go などをビルドして "server" という実行ファイルを作成
RUN go build -o server .

# このコンテナが使う予定のポート番号を指定（単なる目印。実際のポート解放は -p オプションや docker-compose.yml）
EXPOSE 8080

# コンテナ起動時に実行されるコマンド（ビルドした "server" を実行）
CMD ["./server"]


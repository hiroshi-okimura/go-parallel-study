FROM golang:alpine

RUN apk add --no-cache git

WORKDIR /app

COPY go.mod ./
# COPY go.sum ./  # ライブラリを追加したらここを有効にする
RUN go mod download

RUN go install github.com/air-verse/air@latest

COPY . .

# /docker

Docker環境でビルド・実行する。

## 実行コマンド

```bash
docker compose exec haskell $ARGUMENTS
```

## 使い方

- `/docker stack build` - Dockerコンテナ内でビルド
- `/docker stack exec todo-cli -- list` - コンテナ内でCLI実行

## 前提条件

先にコンテナを起動しておく：
```bash
docker compose up -d --build
```

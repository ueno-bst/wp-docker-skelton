# WordPress Docker 即時起動環境

このプロジェクトは、WordPressを即座に起動できるDocker Compose設定を含むスケルトンプロジェクトです。最小限の設定で迅速にWordPress開発環境を構築できます。

## 特徴

- WordPress 6.8 + PHP 8.4 + Apache
- MySQL 8.0
- カスタムプラグインとテーマの開発サポート
- ホストマシンとコンテナ間のシームレスなファイル権限管理
- 簡単なバージョン切り替え

## 必要条件

- Docker
- Docker Compose

## クイックスタート

1. リポジトリをクローンまたはダウンロード

```bash
git clone [リポジトリURL]
cd [プロジェクト名]
```

2. 環境設定ファイルを準備

```bash
cp .env.example .env
```

必要に応じて `.env` ファイルを編集してください。特にユーザーIDとグループIDをホストマシンのものと一致させるには：

```bash
# ホストマシンのIDを確認
id -u  # DOCKER_UIDに設定する値
id -g  # DOCKER_GIDに設定する値
```

3. Docker環境を起動

```bash
docker-compose up -d
```

4. ブラウザでWordPressにアクセス

ブラウザで http://localhost を開き、WordPressのセットアップを完了してください。

## ディレクトリ構造

- `.wordpress/` - WordPressコアファイル (自動生成)
- `plugins/` - カスタムプラグイン開発用ディレクトリ
- `themes/` - カスタムテーマ開発用ディレクトリ
- `Dockerfile` - WordPressコンテナ設定
- `docker-compose.yaml` - サービス構成
- `.env.example` - 環境変数テンプレート

## WordPress/PHP バージョンの変更方法

WordPressおよびPHPのバージョンを変更するには、`Dockerfile`の最初の行を編集します：

```dockerfile
# 現在の設定
FROM wordpress:6.8-php8.4-apache

# 例: WordPress 6.4とPHP 8.2に変更する場合
FROM wordpress:6.4-php8.2-apache
```

利用可能なタグは [WordPress 公式 Docker イメージ](https://hub.docker.com/_/wordpress) で確認できます。

変更後、以下のコマンドでコンテナを再ビルドして再起動します：

```bash
docker-compose down
docker-compose build
docker-compose up -d
```

## カスタムプラグイン・テーマの開発

`plugins/`および`themes/`ディレクトリにファイルを追加すると、WordPressの対応するディレクトリに自動的にマウントされます。これにより、ホストマシン上で開発しながらリアルタイムでWordPressに変更が反映されます。

## データベース管理

データベースデータはDockerボリュームに保存されます。完全にリセットするには：

```bash
docker-compose down -v
```

## トラブルシューティング

### 権限の問題

ファイルの権限問題が発生した場合は、`.env`ファイルの`DOCKER_UID`と`DOCKER_GID`がホストマシンのユーザー/グループIDと一致していることを確認してください。

### ポートの競合

ポート80が既に使用されている場合は、`docker-compose.yaml`ファイルでポートマッピングを変更してください：

```yaml
ports:
  - "8080:80"  # 8080ポート（または任意の空きポート）にマッピング
```

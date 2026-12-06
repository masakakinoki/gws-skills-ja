# gws 認証リファレンス

> 初回セットアップ or 認証エラー時のみ参照。通常運用では読み込み不要。

## 認証モード

### 1. ブラウザ OAuth（個人 / 対話）

```bash
gws auth login              # 既定スコープ
gws auth login --readonly   # 読み取り専用スコープのみ
gws auth login --full       # cloud-platform/pubsub 含む全スコープ
gws auth login --scopes "https://www.googleapis.com/auth/drive.readonly,..."
gws auth login --services drive,gmail,sheets
```

### 2. Service Account（サーバー / バッチ）

```bash
export GOOGLE_APPLICATION_CREDENTIALS=/path/to/key.json
```

Workspace ユーザに代わって動かす場合はサービスアカウントにドメインワイド委任を設定してください。

### 3. 事前取得トークン

```bash
export GOOGLE_WORKSPACE_CLI_TOKEN="ya29.xxx"   # 最優先で使われる
```

## 状態確認・解除

```bash
gws auth status   # 現在のアカウント・スコープ
gws auth export   # 復号した資格情報を stdout に出力
gws auth logout   # 資格情報とトークンキャッシュを削除
```

## 関連環境変数

| 変数 | 役割 |
|------|------|
| `GOOGLE_WORKSPACE_CLI_TOKEN` | 事前取得 OAuth2 アクセストークン (最優先) |
| `GOOGLE_WORKSPACE_CLI_CREDENTIALS_FILE` | OAuth credentials JSON のパス |
| `GOOGLE_WORKSPACE_CLI_CLIENT_ID` | `gws auth login` 用 OAuth クライアント ID |
| `GOOGLE_WORKSPACE_CLI_CLIENT_SECRET` | `gws auth login` 用 OAuth シークレット |
| `GOOGLE_APPLICATION_CREDENTIALS` | サービスアカウント鍵のパス |
| `GOOGLE_WORKSPACE_PROJECT_ID` | クォータ・課金用 GCP プロジェクト ID 上書き |

## よくあるエラー

| 症状 | 対処 |
|------|------|
| Exit code 2 (Auth error) | `gws auth login` を再実行 |
| `permission denied` | `gws auth login --full` でスコープを取り直す、または `--services` で対象 API を含める |
| `invalid_grant` | `gws auth logout` → 再ログイン |

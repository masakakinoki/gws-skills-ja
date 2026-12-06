# gws CLI インストール

> このファイルはセットアップ時のみ参照。日常運用では読み込み不要。

## バイナリの導入

```bash
# 推奨: npm 経由（クロスプラットフォーム）
npm install -g @googleworkspace/cli

# 動作確認
gws --version       # → gws 0.22.5
which gws           # → /opt/homebrew/bin/gws など
```

> ⚠️ Homebrew には別ツール `gws` (streakycobra/gws, git worktree管理) が存在し競合します。
> `which -a gws` で同名コマンドの順序を確認してください。

## GCP プロジェクト + OAuth クライアントの自動構成

`gcloud` CLI が必要です（未導入なら https://cloud.google.com/sdk/docs/install）。

```bash
# 既存プロジェクトを使う場合
gws auth setup --project YOUR_PROJECT_ID --login

# プロジェクトから自動作成する場合
gws auth setup --login
```

このコマンドが自動で行うこと:
- GCP プロジェクトの作成 or 選択
- 必要な Google Workspace API の一括有効化
- OAuth クライアント ID / シークレットの作成
- ローカル設定への保存
- `gws auth login` 連続実行（ブラウザでスコープ承認）

## 配布バンドルから一括セットアップ

```bash
bash bootstrap.sh
```

Node.js / gws / gcloud の有無を順に判定し、不足分の導入から OAuth ログイン、スキル配置まで対話形式で完了します。

---
name: gws-setup
description: "Google Workspace CLI (gws) の初回セットアップ案内。「gws セットアップ」「gws を入れて」「Google Workspace の初期設定」「Workspace API セットアップ」「OAuth 設定したい」「Gmail/Drive/Sheets を Claude Code / Codex から触れるようにして」「Googleアカウント連携」「初期セットアップ」と言われた場合に使用。Node.js → gws → gcloud → gws auth setup → スキル配置 の流れを対話的に案内する。"
metadata:
  version: 0.22.5
  openclaw:
    category: "productivity"
    requires:
      bins: []
---

# gws Setup — Google Workspace CLI 初回セットアップ

ユーザが「gws をセットアップしたい」「Workspace API を Claude から使えるようにしたい」と言ったときに使う。**実行型ではなく案内型のスキル**で、判断分岐をユーザに確認しながら最短ルートを案内する。

## 前提判定 (Step 0)

最初に以下を確認し、状況に応じてルートを分岐する。

```bash
# 1. リポジトリが clone 済みか（ディレクトリ名は gws-skills-ja）
ls -d ./gws-skills-ja 2>/dev/null
ls -la ./bootstrap.sh 2>/dev/null

# 2. gws / gcloud / node が既に入っているか
which gws gcloud node 2>&1
gws --version 2>&1
```

### ルート分岐

| 状況 | 取るルート |
|------|-----------|
| clone 済み + 何も入っていない | **ルートA: bootstrap.sh 一発** |
| clone 済みで、gws は入っている | **ルートB: install-skills.sh のみ** |
| 未 clone で、CLIだけ手動で入れたい | **ルートC: 手動セットアップ** |

ユーザに「https://github.com/masakakinoki/gws-skills-ja を clone 済みですか?」と確認してからルートを決めること。

---

## ルートA: bootstrap.sh で一発セットアップ (推奨)

```bash
git clone https://github.com/masakakinoki/gws-skills-ja.git
cd gws-skills-ja
bash bootstrap.sh
```

既に `gws-skills-ja` がある場合は clone を飛ばし、そのディレクトリで `bash bootstrap.sh` を実行する。

`bootstrap.sh` が以下を順番に確認・実行する。各ステップで必ず y/N 確認が出る。

1. OS判定 (macOS / Linux)
2. **Node.js** 有無 → 無ければ macOS のみ Homebrew で `node` を導入（確認あり）。Linux は手動
3. **gws CLI** 有無 → 無ければ `npm install -g @googleworkspace/cli`（確認あり。macOS / Linux 共通）
4. **gcloud CLI** 有無 → 無ければ macOS のみ Homebrew で `google-cloud-sdk` を導入（確認あり）。Linux は手動（未導入でも続行可）
5. **`gws auth setup --login`** 実行 → GCPプロジェクト作成・API一括有効化・OAuthクライアント作成・ブラウザでログイン (全部自動)
6. スキル配置先を選択し、gws-* スキルを Claude Code / Codex のスキルディレクトリに配置
7. 認証状態の確認

完了後は選択した AI ツールを再起動するだけ。

---

## ルートB: スキルだけ入れる (gws 導入済みの人)

```bash
cd gws-skills-ja
bash install-skills.sh
```

選択した AI ツールのスキルディレクトリに gws-* をコピーするだけ。CLI と認証は触らない。

---

## ルートC: 手動セットアップ

bootstrap.sh を使いたくない / リポジトリを clone しない場合の手順。詳細は references を読む。

```bash
# macOS
brew install node
npm install -g @googleworkspace/cli
brew install --cask google-cloud-sdk
gws auth setup --login
```

詳細手順とエラー対処は以下を参照:
- インストールの詳細 → `../gws-shared/references/installation.md`
- 認証モード・スコープ・環境変数 → `../gws-shared/references/authentication.md`

---

## ブラウザでの操作 (Step 5 の途中で発生)

`gws auth setup --login` を実行すると、合計 **2〜3回ブラウザが自動で開きます**。各画面で何を承認すべきかをユーザに事前に伝えること。

### 5-1. gcloud の Google ログイン

`gws auth setup` 内部で `gcloud auth login` が呼ばれ、ブラウザで Google アカウントを選択する画面が出る。

| 何 | 操作 |
|---|------|
| アカウント選択 | **Workspace を使うアカウント**を選ぶ（個人 Gmail でも可） |
| 「Google Auth Library が Google アカウントへのアクセスをリクエスト」 | **許可** |
| ローカルブラウザに `You are now authenticated...` と表示 | タブを閉じてターミナルに戻る |

### 5-2. GCP プロジェクト承認 (新規作成時のみ)

`--project` 未指定で新規作成が走った場合、ブラウザで Cloud Console の同意ページが出ることがある。

- プロジェクト名はデフォルトで OK（あとから rename 可）
- 課金アカウント紐付けは **不要**（Workspace API は無料）

### 5-3. gws auth login: OAuth スコープ同意

`gws` 自体が再度ブラウザを開き、Workspace API のスコープ承認を求める。

| 何 | 操作 |
|---|------|
| 再度アカウント選択 | 5-1 と同じアカウント |
| **「Google でログイン」未確認アプリ警告** | 「詳細」→「(プロジェクト名) に移動」をクリック (自分で作ったプロジェクトなので安全) |
| スコープ一覧 (Gmail / Drive / Sheets / Calendar 等) | **すべて許可** |
| `Authentication complete` と出る | タブを閉じてターミナルへ |

### 5-4. テストユーザー登録が必要なケース

OAuth クライアントが **「テスト中」** の状態だと、自分のアカウントでも以下のエラーが出ることがある:

```
Error 403: access_denied
このアプリは Google の確認プロセスを完了していません
```

対処:
1. https://console.cloud.google.com/apis/credentials/consent を開く
2. 自分のプロジェクトを選択
3. 「テストユーザー」セクションに自分のメールアドレスを追加
4. もう一度 `gws auth login` を実行

> 💡 個人利用なら「公開ステータス: テスト中」のまま、自分をテストユーザーに入れて使い続けて問題ない。本番公開には Google の審査が必要。

### 5-5. ブラウザ自動オープンが失敗する場合

リモート SSH や WSL で実行すると `xdg-open` が動かないことがある。その場合 gws はコンソールに URL を表示するので、その URL を手元のブラウザに **手動でコピペ** して同じ操作を行う。

---

## 完了確認

```bash
gws auth status          # 認証状態
gws drive files list --params '{"pageSize": 3}'   # 動作テスト
ls ~/.claude/skills/ ~/.codex/skills/ 2>/dev/null | grep gws-   # スキル配置確認
```

最後に「選択した AI ツールを再起動してください。再起動後『ドライブのファイル一覧を見せて』と話しかけて動けば完了です。」とユーザに伝える。

---

## よくあるエラー (要点だけ)

| 症状 | 対処 |
|------|------|
| `gws: command not found` (npm 導入直後) | `npm config get prefix` の `bin/` が `$PATH` に入っているか確認 |
| Homebrew の `gws` (streakycobra) と衝突 | `brew uninstall gws` または npm 版を優先 |
| `gws auth setup` で gcloud 認証エラー | `gcloud auth login` を先に実行 |
| 認証通過後に `permission denied` | `gws auth login --full` でスコープ再取得 |
| ブラウザで `403 access_denied` | 5-4 のテストユーザー登録を行う |
| ブラウザが開かない (SSH/WSL等) | 5-5 の手動コピペ手順を案内 |
| OAuth同意画面で「アプリは検証されていません」 | 「詳細」→「(プロジェクト名) に移動」で進める (自作プロジェクトなので安全) |

詳細トラブルシュートは `../gws-shared/references/authentication.md` を参照。

---

## このスキルの責務

- ✅ ユーザの状況を聞いて最短ルートを選ぶ
- ✅ 各ステップの実行コマンドを提示する
- ✅ エラー時の typical な切り分けを案内する
- ❌ 実行型スキルではない (`gws-drive` 等の各API操作は別スキル)
- ❌ 詳細な認証手順は持たない (`gws-shared/references/` に逃がしてある)

# gws Skills Index

38 個の Google Workspace 関連スキル (gws CLI v0.22.5 ベース、日本語トリガー対応)

| Skill | Description |
|-------|-------------|
| `gws-admin-reports` | Google Workspace Admin SDK: 監査ログ・利用レポート取得。「監査ログ」「アクセスログ」「ユーザー利用状況」「Adminレポート」「不正アクセス調査」と言われた場合に使用。 |
| `gws-calendar-agenda` | Google Calendar: 今後の予定を全カレンダー横断で表示。「今日の予定」「今週の予定」「明日の予定」「直近の予定」「これからの予定」「アジェンダ」と言われた場合に使用。 |
| `gws-calendar-insert` | Google Calendar: 予定を新規作成。「予定を追加」「予定を入れて」「会議を登録」「ミーティング作成」「イベント追加」と言われた場合に使用。 |
| `gws-calendar` | Google Calendar: カレンダーと予定の管理。「カレンダー確認」「カレンダー作成」「カレンダー削除」「カレンダー共有」「予定の編集」と言われた場合に使用。今後の予定一覧は gws-calendar-agenda、予定の新規追加は gws-calendar-insert を使うこと。 |
| `gws-chat-send` | Google Chat: スペースにメッセージ送信。「Chatに投稿」「Chatに送信」「スペースに通知」「Chatでメッセージ」と言われた場合に使用。 |
| `gws-chat` | Google Chat: Chatスペース・メッセージ管理。「Chatスペース」「Chat確認」「スペース作成」「メンバー追加」と言われた場合に使用。メッセージ送信だけなら gws-chat-send を使うこと。 |
| `gws-classroom` | Google Classroom: クラス・名簿・課題の管理。「Classroom」「クラス作成」「生徒一覧」「課題管理」「コースワーク」と言われた場合に使用。 |
| `gws-docs-write` | Google Docs: ドキュメントに本文を追記。「Docsに追記」「ドキュメントに書き足し」「文末に追加」と言われた場合に使用。 |
| `gws-docs` | Google Docs: ドキュメント読み書き。「Docs」「Googleドキュメント」「文書を読んで」「ドキュメント確認」「文書編集」と言われた場合に使用。本文追記だけなら gws-docs-write を使うこと。 |
| `gws-drive-upload` | Google Drive: ファイルをアップロード（メタデータ自動付与）。「Driveにアップロード」「ファイルを上げる」「Driveに保存」「ドライブにアップ」と言われた場合に使用。 |
| `gws-drive` | Google Drive: ファイル・フォルダ・共有ドライブ管理。「Drive」「ドライブ」「ファイル一覧」「フォルダ作成」「ファイル検索」「共有設定」「権限変更」と言われた場合に使用。ファイルアップロードだけなら gws-drive-upload を使うこと。 |
| `gws-events-renew` | Google Workspace Events: 購読の期限延長・再有効化。「購読を更新」「サブスク延長」「Subscription renew」「Events更新」と言われた場合に使用。 |
| `gws-events-subscribe` | Google Workspace Events: イベント購読を新規作成しNDJSONでストリーム。「Eventsを購読」「イベント監視」「変更通知」「Subscribe」と言われた場合に使用。 |
| `gws-events` | Google Workspace Events: イベント購読の管理。「Workspace Events」「イベント購読一覧」「Eventsサブスクリプション」と言われた場合に使用。新規購読は gws-events-subscribe、期限延長は gws-events-renew を使うこと。 |
| `gws-forms` | Google Forms: フォーム読み書き。「Forms」「Googleフォーム」「フォーム作成」「アンケート」「回答取得」と言われた場合に使用。 |
| `gws-gmail-forward` | Gmail: メールを新しい宛先に転送。「メールを転送」「Forward」「転送して」と言われた場合に使用。 |
| `gws-gmail-read` | Gmail: メール本文・ヘッダーを読み取り。「メールを読んで」「メール内容確認」「メール本文を取得」と言われた場合に使用。 |
| `gws-gmail-reply-all` | Gmail: メールに全員返信（スレッド自動処理）。「全員返信」「Reply all」「Reply-all」と言われた場合に使用。 |
| `gws-gmail-reply` | Gmail: メールに返信（スレッド自動処理）。「メールに返信」「Reply」「返信して」と言われた場合に使用。全員返信は gws-gmail-reply-all を使うこと。 |
| `gws-gmail-send` | Gmail: メールを送信。「メール送信」「Gmail送って」「メール出して」「メールを書いて」と言われた場合に使用。 |
| `gws-gmail-watch` | Gmail: 新着メールを監視しNDJSONでストリーム。「メール監視」「Gmail watch」「新着メール監視」と言われた場合に使用。 |
| `gws-gmail` | Gmail: メールの送受信・管理。「Gmail」「メール」「Eメール」「受信箱」「メールボックス」と言われた場合に使用。送信のみは gws-gmail-send、本文読込は gws-gmail-read、返信は gws-gmail-reply、全員返信は gws-gmail-reply-all、転送は gws-gmail-forward、新着監視は gws-gmail-watch を使うこと。 |
| `gws-keep` | Google Keep: メモ管理。「Keep」「Googleメモ」「メモ確認」「Keepに保存」と言われた場合に使用。 |
| `gws-meet` | Google Meet: 会議室の管理。「Meet」「会議URL」「ビデオ会議」「Meetリンク」「Meet会議」と言われた場合に使用。 |
| `gws-modelarmor-create-template` | Google Model Armor: 安全テンプレートを新規作成。「Armorテンプレ作成」「安全テンプレ作って」「Model Armorテンプレート」と言われた場合に使用。 |
| `gws-modelarmor-sanitize-prompt` | Google Model Armor: ユーザープロンプトをテンプレで安全チェック。「プロンプトを安全チェック」「入力をsanitize」「prompt sanitize」と言われた場合に使用。 |
| `gws-modelarmor-sanitize-response` | Google Model Armor: モデル応答をテンプレで安全チェック。「応答を安全チェック」「出力をsanitize」「response sanitize」と言われた場合に使用。 |
| `gws-modelarmor` | Google Model Armor: コンテンツ安全フィルタ。「Model Armor」「コンテンツ安全」「PIIフィルタ」「セーフティチェック」と言われた場合に使用。テンプレ作成は gws-modelarmor-create-template、入力チェックは gws-modelarmor-sanitize-prompt、応答チェックは gws-modelarmor-sanitize-response を使うこと。 |
| `gws-people` | Google People: 連絡先・プロフィール管理。「連絡先」「コンタクト」「People」「アドレス帳」と言われた場合に使用。 |
| `gws-script-push` | Google Apps Script: ローカルファイルをGASプロジェクトにアップロード。「GASにpush」「Apps Scriptに反映」「clasp push 的なやつ」「GASをアップロード」と言われた場合に使用。 |
| `gws-script` | Google Apps Script: GASプロジェクト管理。「Apps Script」「GAS」「スクリプト管理」「GASプロジェクト」と言われた場合に使用。ローカルファイルのpushだけなら gws-script-push を使うこと。 |
| `gws-setup` | Google Workspace CLI (gws) の初回セットアップ案内。「gws セットアップ」「gws を入れて」「Google Workspace の初期設定」「Workspace API セットアップ」「OAuth 設定したい」「Gmail/Drive/Sheets を Claude から触れるようにして」「Googleアカウント連携」「初期セットアップ」と言われた場合に使用。Node.js → gws → gcloud → gws auth setup → スキル配置 の流れを対話的に案内する。 |
| `gws-shared` | gws CLI: Shared patterns for authentication, global flags, and output formatting. |
| `gws-sheets-append` | Google Sheets: 行を末尾に追加。「シートに行追加」「スプレッドシートに追記」「行をappend」と言われた場合に使用。 |
| `gws-sheets-read` | Google Sheets: セルの値を読み取り。「シートを読んで」「スプレッドシート確認」「セルの値」「範囲を読む」と言われた場合に使用。 |
| `gws-sheets` | Google Sheets: スプレッドシート読み書き。「Sheets」「スプレッドシート」「Googleシート」「シート編集」と言われた場合に使用。値の読み取りだけなら gws-sheets-read、行追記だけなら gws-sheets-append を使うこと。 |
| `gws-slides` | Google Slides: プレゼン読み書き。「Slides」「プレゼン」「スライド作成」「Googleスライド」と言われた場合に使用。 |
| `gws-tasks` | Google Tasks: タスクリスト管理。「Tasks」「タスク管理」「ToDoリスト」「タスク一覧」「Googleタスク」と言われた場合に使用。 |

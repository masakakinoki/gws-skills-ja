#!/usr/bin/env bash
# gws Skill Bundle — Bootstrap
# 環境チェック → 不足ツールの自動インストール → GCP/OAuth セットアップ → スキル配置
# 対応OS: macOS / Linux (Ubuntu/Debian)

set -euo pipefail

# ─── 表示ユーティリティ ────────────────────────────────
BOLD=$(tput bold 2>/dev/null || true)
DIM=$(tput dim 2>/dev/null || true)
RED=$(tput setaf 1 2>/dev/null || true)
GREEN=$(tput setaf 2 2>/dev/null || true)
YELLOW=$(tput setaf 3 2>/dev/null || true)
BLUE=$(tput setaf 4 2>/dev/null || true)
RESET=$(tput sgr0 2>/dev/null || true)

section() { printf "\n${BOLD}${BLUE}▶ %s${RESET}\n" "$1"; }
ok()      { printf "  ${GREEN}✓${RESET} %s\n" "$1"; }
warn()    { printf "  ${YELLOW}⚠${RESET} %s\n" "$1"; }
err()     { printf "  ${RED}✗${RESET} %s\n" "$1" >&2; }
ask()     { printf "  ${BOLD}?${RESET} %s " "$1"; }

# ─── 0. OS 判定 ────────────────────────────────────────
section "0. 環境を確認します"

OS="$(uname -s)"
case "$OS" in
  Darwin) PLATFORM="macos" ;;
  Linux)  PLATFORM="linux" ;;
  *) err "未対応のOS: $OS (macOS / Linux のみ対応)"; exit 1 ;;
esac
ok "OS: $PLATFORM"

SCRIPT_DIR="$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"
SKILLS_SRC="${SCRIPT_DIR}/skills"
CLAUDE_SKILLS_DST="${HOME}/.claude/skills"
CODEX_SKILLS_DST="${HOME}/.codex/skills"

# ─── 1. Node.js (gws CLI が npm パッケージのため必須) ──
section "1. Node.js をチェック"

if command -v node >/dev/null 2>&1; then
  NODE_VER="$(node --version)"
  ok "Node.js 検出: ${NODE_VER}"
else
  warn "Node.js が見つかりません。"
  if [ "$PLATFORM" = "macos" ]; then
    if command -v brew >/dev/null 2>&1; then
      ask "Homebrew で node をインストールしますか? [y/N]"
      read -r ans
      [ "$ans" = "y" ] && brew install node || { err "Node.js が必要です。手動でインストールしてください: https://nodejs.org"; exit 1; }
    else
      err "Homebrew が見つかりません。先に https://brew.sh からインストールしてください。"
      exit 1
    fi
  else
    err "Linux の場合は手動で Node.js を導入してください: https://nodejs.org/en/download/package-manager"
    exit 1
  fi
fi

# ─── 2. gws CLI ────────────────────────────────────────
section "2. gws CLI (@googleworkspace/cli) をチェック"

NEED_GWS=0
if command -v gws >/dev/null 2>&1; then
  # 同名別ツール (streakycobra/gws) との衝突を判定
  if gws --version 2>/dev/null | grep -qE '^gws [0-9]'; then
    OUT="$(gws --version 2>&1 | head -1)"
    ok "gws 検出: ${OUT}"
  else
    warn "別の 'gws' コマンド (おそらく streakycobra/gws) が見つかりました。"
    NEED_GWS=1
  fi
else
  warn "gws が見つかりません。"
  NEED_GWS=1
fi

if [ "$NEED_GWS" -eq 1 ]; then
  ask "@googleworkspace/cli を npm でグローバルインストールしますか? [y/N]"
  read -r ans
  if [ "$ans" = "y" ]; then
    npm install -g @googleworkspace/cli
    ok "gws インストール完了"
  else
    err "gws CLI が必要です。中止します。"
    exit 1
  fi
fi

# ─── 3. gcloud CLI ─────────────────────────────────────
section "3. gcloud CLI をチェック (GCPプロジェクト/API自動構成に必要)"

if command -v gcloud >/dev/null 2>&1; then
  ok "gcloud 検出: $(gcloud --version 2>&1 | head -1)"
else
  warn "gcloud が見つかりません。"
  if [ "$PLATFORM" = "macos" ]; then
    if command -v brew >/dev/null 2>&1; then
      ask "Homebrew で google-cloud-sdk をインストールしますか? [y/N]"
      read -r ans
      [ "$ans" = "y" ] && brew install --cask google-cloud-sdk || warn "gcloud なしでも続行できますが、'gws auth setup' は使えません。"
    else
      warn "Homebrew がありません。手動導入: https://cloud.google.com/sdk/docs/install"
    fi
  else
    warn "Linux 用インストール手順: https://cloud.google.com/sdk/docs/install#linux"
  fi
fi

# ─── 4. GCPプロジェクト + OAuth クライアント自動構成 ───
section "4. GCP / OAuth セットアップ"

if command -v gcloud >/dev/null 2>&1; then
  ask "gws auth setup を実行しますか? (GCPプロジェクト+API有効化+OAuthクライアント自動作成) [y/N]"
  read -r ans
  if [ "$ans" = "y" ]; then
    gws auth setup --login
    ok "GCP セットアップ + OAuth ログイン完了"
  else
    warn "スキップしました。後で 'gws auth setup --login' を手動実行してください。"
  fi
else
  warn "gcloud 未インストールのためスキップ。手動セットアップ手順は README.md を参照。"
fi

# ─── 5. スキル配置 ───────────────────────────────────
section "5. スキル配置先を選択"

printf "  1) Claude Code (${CLAUDE_SKILLS_DST})\n"
printf "  2) Codex (${CODEX_SKILLS_DST})\n"
printf "  3) 両方\n"
ask "どこに配置しますか? [1/2/3]"
read -r target_choice

case "$target_choice" in
  2)
    SKILLS_DESTS=("${CODEX_SKILLS_DST}")
    NEXT_AGENT="Codex"
    ;;
  3)
    SKILLS_DESTS=("${CLAUDE_SKILLS_DST}" "${CODEX_SKILLS_DST}")
    NEXT_AGENT="Claude Code / Codex"
    ;;
  *)
    SKILLS_DESTS=("${CLAUDE_SKILLS_DST}")
    NEXT_AGENT="Claude Code"
    ;;
esac

INSTALLED=0
SKIPPED=0
for dst in "${SKILLS_DESTS[@]}"; do
  mkdir -p "${dst}"
  section "スキルを ${dst} に配置"
  for dir in "${SKILLS_SRC}"/*/; do
    name="$(basename "$dir")"
    target="${dst}/${name}"
    if [ -d "$target" ]; then
      ask "${name} は既存です。上書きしますか? [y/N/a=以降すべて上書き]"
      read -r ans
      case "$ans" in
        a) OVERWRITE_ALL=1; rm -rf "$target"; cp -R "$dir" "$target"; ((INSTALLED++)) ;;
        y) rm -rf "$target"; cp -R "$dir" "$target"; ((INSTALLED++)) ;;
        *)
          if [ "${OVERWRITE_ALL:-0}" = "1" ]; then
            rm -rf "$target"; cp -R "$dir" "$target"; ((INSTALLED++))
          else
            ((SKIPPED++))
          fi ;;
      esac
    else
      cp -R "$dir" "$target"
      ((INSTALLED++))
    fi
  done
done

ok "インストール: ${INSTALLED} 件 / スキップ: ${SKIPPED} 件"

# ─── 6. 動作確認 ───────────────────────────────────────
section "6. 動作確認"

if gws auth status >/dev/null 2>&1; then
  ok "認証OK — Claude Code を再起動するとスキルが認識されます。"
else
  warn "未認証です。'gws auth login' で認証してください。"
fi

printf "\n${BOLD}${GREEN}セットアップ完了!${RESET}\n"
printf "  • スキル配置先: ${SKILLS_DESTS[*]}\n"
printf "  • 試す: ${DIM}gws drive files list --params '{\"pageSize\": 5}'${RESET}\n"
printf "  • ${NEXT_AGENT} を再起動して 「Driveのファイル一覧を見せて」 と話しかけてみてください。\n"

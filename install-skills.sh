#!/usr/bin/env bash
# スキルを Claude Code / Codex のスキルディレクトリにコピーするだけの軽量スクリプト
# (gws / gcloud / 認証は既に済んでいる人向け)
set -euo pipefail

SCRIPT_DIR="$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"
SRC="${SCRIPT_DIR}/skills"
CLAUDE_DST="${HOME}/.claude/skills"
CODEX_DST="${HOME}/.codex/skills"

if ! command -v gws >/dev/null 2>&1; then
  echo "⚠ gws CLI が見つかりません。"
  echo "  → bootstrap.sh を実行するか、'npm install -g @googleworkspace/cli' で導入してください。"
  exit 1
fi

echo "配置先を選んでください:"
echo "  1) Claude Code (${CLAUDE_DST})"
echo "  2) Codex (${CODEX_DST})"
echo "  3) 両方"
read -r -p "? [1/2/3] " target_choice

case "$target_choice" in
  2) DESTS=("$CODEX_DST"); NEXT_AGENT="Codex" ;;
  3) DESTS=("$CLAUDE_DST" "$CODEX_DST"); NEXT_AGENT="Claude Code / Codex" ;;
  *) DESTS=("$CLAUDE_DST"); NEXT_AGENT="Claude Code" ;;
esac

N=0
for dst in "${DESTS[@]}"; do
  mkdir -p "$dst"
  for dir in "$SRC"/*/; do
    name="$(basename "$dir")"
    target="$dst/$name"
    [ -d "$target" ] && rm -rf "$target"
    cp -R "$dir" "$target"
    ((N++))
  done
done
echo "✓ ${N} 個のスキルを ${DESTS[*]} に配置しました。"
echo "  ${NEXT_AGENT} を再起動してください。"

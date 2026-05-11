#!/usr/bin/env bash
# Install research-paper-reading into Cursor personal skills (~/.cursor/skills/).
# Usage: ./scripts/install.sh
#    or: curl -fsSL ... | bash  (after cloning this repo)

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILL_SRC="${ROOT}/research-paper-reading"
DEST="${HOME}/.cursor/skills/research-paper-reading"

if [[ ! -f "${SKILL_SRC}/SKILL.md" ]]; then
  echo "error: expected ${SKILL_SRC}/SKILL.md — run this script from the cloned repo root." >&2
  exit 1
fi

mkdir -p "${HOME}/.cursor/skills"
rm -rf "${DEST}"
ln -sf "${SKILL_SRC}" "${DEST}"
echo "Linked: ${DEST} -> ${SKILL_SRC}"
echo "Restart Cursor or reload skills if needed; then use the research-paper-reading skill in chat."

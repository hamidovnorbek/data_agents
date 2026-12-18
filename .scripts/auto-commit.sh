#!/bin/bash
# Obsidian vault auto-commit + auto-push.
# Har 10 daqiqada ishga tushadi. O'zgarish bo'lmasa — hech narsa qilmaydi.
set -e
cd /root/obsidian-vault
if [ -n "$(git status --porcelain)" ]; then
  git add -A
  git commit -qm "auto: $(date -u +%Y-%m-%dT%H:%M:%SZ)" || true
  git push -q origin main 2>/dev/null || true
fi

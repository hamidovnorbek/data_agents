#!/bin/bash
# Obsidian vault auto-commit — barcha agentlar yozgan narsalarni git'ga saqlab turadi.
# Har 10 daqiqada ishga tushadi (cron). O'zgarish bo'lmasa — hech narsa qilmaydi.
set -e
cd /root/obsidian-vault
if [ -n "$(git status --porcelain)" ]; then
  git add -A
  git commit -qm "auto: $(date -u +%Y-%m-%dT%H:%M:%SZ)" || true
fi

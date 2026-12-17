#!/bin/bash
cd /mnt/c/Users/huihan/Desktop/vllm/deepwiki/github/vllm-v0.35.0-study || exit 90
git config --global --add safe.directory /mnt/c/Users/huihan/Desktop/vllm/deepwiki/github/vllm-v0.35.0-study

LOG=/mnt/c/Users/huihan/Desktop/vllm/deepwiki/github/vllm-v0.35.0-study/_push3.log
echo "=== local commits ===" > "$LOG" 2>&1
git --no-pager log --oneline -4 >> "$LOG" 2>&1

echo "=== fetch remote ===" >> "$LOG" 2>&1
GIT_SSH_COMMAND="ssh -o BatchMode=yes -o StrictHostKeyChecking=accept-new -o ConnectTimeout=15" \
  git ls-remote git@github.com:hanhui790127/vllm-code-wiki.git >> "$LOG" 2>&1
echo "LSREMOTE_RC=$?" >> "$LOG"

echo "=== push via SSH ===" >> "$LOG" 2>&1
GIT_SSH_COMMAND="ssh -o BatchMode=yes -o StrictHostKeyChecking=accept-new -o ConnectTimeout=15" \
  git push git@github.com:hanhui790127/vllm-code-wiki.git main:main >> "$LOG" 2>&1
echo "PUSH_RC=$?" >> "$LOG"

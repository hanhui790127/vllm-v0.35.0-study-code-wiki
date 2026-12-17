#!/bin/bash
cd /mnt/c/Users/huihan/Desktop/vllm/deepwiki/github/vllm-v0.35.0-study || exit 90
git config --global --add safe.directory /mnt/c/Users/huihan/Desktop/vllm/deepwiki/github/vllm-v0.35.0-study

echo "=== push via SSH ===" > _push2.log 2>&1
GIT_SSH_COMMAND="ssh -o BatchMode=yes -o StrictHostKeyChecking=accept-new" \
  git push git@github.com:hanhui790127/vllm-v0.35.0-study-code-wiki.git main:main >> _push2.log 2>&1
echo "PUSH_RC=$?" >> _push2.log

echo "=== log ===" >> _push2.log 2>&1
git --no-pager log --oneline -5 >> _push2.log 2>&1

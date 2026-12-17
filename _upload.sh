#!/bin/bash
cd /mnt/c/Users/huihan/Desktop/vllm/deepwiki/github/vllm-v0.35.0-study || exit 90
git config --global --add safe.directory /mnt/c/Users/huihan/Desktop/vllm/deepwiki/github/vllm-v0.35.0-study
git config user.email "hanhui790127@users.noreply.github.com"
git config user.name "hanhui790127"

echo "=== before commit ===" > _upload.log 2>&1
git status --short >> _upload.log 2>&1
git add README.md >> _upload.log 2>&1
git commit -m "Simplify README to concise project title" >> _upload.log 2>&1
echo "COMMIT_RC=$?" >> _upload.log

echo "=== log ===" >> _upload.log 2>&1
git --no-pager log --oneline -5 >> _upload.log 2>&1

echo "=== push ===" >> _upload.log 2>&1
GIT_SSH_COMMAND="ssh -o BatchMode=yes -o StrictHostKeyChecking=accept-new" \
  git push origin main:main >> _upload.log 2>&1
echo "PUSH_RC=$?" >> _upload.log

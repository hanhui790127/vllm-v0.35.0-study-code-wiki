#!/bin/bash
BASE=/mnt/c/Users/huihan/Desktop/vllm/deepwiki/github/vllm-v0.35.0-study
OUT=$BASE/_push_exec.log
{
echo "=== date ==="
date
cd "$BASE" || exit 90

echo "=== cleanup temp scripts ==="
rm -f _prepush_probe.sh _inspect_remote.sh

echo "=== git init ==="
git init -b main 2>&1
git config --global --add safe.directory "$BASE"
git config user.email "hanhui790127@users.noreply.github.com"
git config user.name "hanhui790127"

echo "=== set remote ==="
git remote remove origin 2>/dev/null
git remote add origin git@github.com:hanhui790127/vllm-v0.35.0-study-code-wiki.git
git remote -v

echo "=== fetch remote main ==="
GIT_SSH_COMMAND="ssh -o BatchMode=yes -o StrictHostKeyChecking=accept-new -o ConnectTimeout=12" \
  timeout 60 git fetch origin main 2>&1
echo "FETCH_RC=$?"

echo "=== soft reset onto remote initial commit (keep working tree) ==="
git reset --soft origin/main 2>&1
echo "RESET_RC=$?"

echo "=== status summary ==="
git status --short | wc -l

echo "=== git add -A ==="
git add -A 2>&1
echo "ADD_RC=$?"
echo "STAGED_COUNT=$(git diff --cached --name-only | wc -l)"

echo "=== commit ==="
git commit -m "Archive DeepWiki vLLM v0.35.0 Study (58 pages) with full-text search and Pages workflow" 2>&1
echo "COMMIT_RC=$?"

echo "=== log ==="
git --no-pager log --oneline -5 2>&1

echo "=== push ==="
GIT_SSH_COMMAND="ssh -o BatchMode=yes -o StrictHostKeyChecking=accept-new -o ConnectTimeout=12" \
  timeout 300 git push origin main:main 2>&1
echo "PUSH_RC=$?"

echo "=== done ==="
date
} > "$OUT" 2>&1
exit 0

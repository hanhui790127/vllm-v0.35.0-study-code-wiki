#!/bin/bash
OUT=/mnt/c/Users/huihan/Desktop/vllm/deepwiki/github/vllm-v0.35.0-study/_netprobe.log
{
echo "=== ~/.ssh/config ==="
cat ~/.ssh/config 2>&1
echo "=== env proxies ==="
env | grep -i proxy 2>&1
echo "=== DNS ==="
getent hosts github.com 2>&1
getent hosts ssh.github.com 2>&1
echo "=== test github.com:22 direct ==="
timeout 15 bash -c 'cat < /dev/null > /dev/tcp/github.com/22' 2>&1; echo "tcp22_rc=$?"
echo "=== test ssh.github.com:443 direct ==="
timeout 15 bash -c 'cat < /dev/null > /dev/tcp/ssh.github.com/443' 2>&1; echo "tcp443_rc=$?"
echo "=== ssh -T with forced port22 ==="
timeout 20 ssh -o BatchMode=yes -o StrictHostKeyChecking=accept-new -o ConnectTimeout=10 -p 22 -T git@github.com 2>&1; echo "ssh22_rc=$?"
echo "=== ssh -T via ssh.github.com:443 ==="
timeout 20 ssh -o BatchMode=yes -o StrictHostKeyChecking=accept-new -o ConnectTimeout=10 -p 443 -T git@ssh.github.com 2>&1; echo "ssh443_rc=$?"
echo "=== test https 443 ==="
timeout 15 bash -c 'cat < /dev/null > /dev/tcp/github.com/443' 2>&1; echo "https443_rc=$?"
} > "$OUT" 2>&1

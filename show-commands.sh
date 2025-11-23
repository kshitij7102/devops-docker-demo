#!/usr/bin/env bash
set -euo pipefail

echo "=== Demo: Basic Linux Commands inside container ==="
echo
echo "Working directory:"
pwd
echo

echo "List files (ls -la):"
ls -la
echo

echo "Kernel / OS (uname -a):"
uname -a
echo

echo "Disk usage (df -h):"
df -h
echo

echo "Memory (free -h):"
free -h
echo

echo "Top processes (ps):"
ps aux --sort=-%mem | head -n 10
echo

echo "Network interfaces (ip addr):"
ip addr show
echo

echo "Ping to google (ping -c 2):"
ping -c 2 google.com || echo "ping may be blocked in some environments"
echo

echo "DNS lookup (dig or nslookup):"
if command -v dig >/dev/null 2>&1; then
  dig +short google.com
else
  nslookup google.com || true
fi
echo

echo "Git version:"
git --version || true
echo

echo "Environment (env | sort):"
env | sort
echo
echo "=== End of demo ==="

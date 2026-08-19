#!/bin/bash
echo "=== Wayback - All sensitive paths ==="
echo "--- robots.txt ---"
curl -s "https://web.archive.org/web/2024/https://au.jora.com/robots.txt" -m 15 2>/dev/null | head -50

echo ""
echo "--- sitemap.xml ---"
curl -s "https://web.archive.org/web/2024/https://au.jora.com/sitemap.xml" -m 15 2>/dev/null | head -50

echo ""
echo "--- /rpc/ endpoint ---"
curl -sI "https://web.archive.org/web/2024/https://au.jora.com/rpc/" -m 15 2>/dev/null | head -10

echo ""
echo "--- /pulse_feedback/ endpoint ---"
curl -sI "https://web.archive.org/web/2024/https://au.jora.com/pulse_feedback/" -m 15 2>/dev/null | head -10

echo ""
echo "--- /vanity/ endpoint ---"
curl -sI "https://web.archive.org/web/2024/https://au.jora.com/vanity/" -m 15 2>/dev/null | head -10

echo ""
echo "--- .env files ---"
curl -sI "https://web.archive.org/web/2024/https://au.jora.com/.env" -m 15 2>/dev/null | head -10

echo ""
echo "--- /rails/info/ ---"
curl -sI "https://web.archive.org/web/2024/https://au.jora.com/rails/info/" -m 15 2>/dev/null | head -10

echo ""
echo "--- /users/sign_in ---"
curl -s "https://web.archive.org/web/2024/https://au.jora.com/users/sign_in" -m 15 2>/dev/null | grep -oP 'action="[^"]*"' | head -5

echo ""
echo "--- /users/sign_up ---"
curl -s "https://web.archive.org/web/2024/https://au.jora.com/users/sign_up" -m 15 2>/dev/null | grep -oP 'action="[^"]*"' | head -5

echo ""
echo "--- OAuth callbacks ---"
curl -s "https://web.archive.org/web/2024/https://au.jora.com/users/auth/google_oauth2" -m 15 2>/dev/null | head -20
curl -s "https://web.archive.org/web/2024/https://au.jora.com/users/auth/facebook" -m 15 2>/dev/null | head -20

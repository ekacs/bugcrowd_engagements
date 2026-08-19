#!/bin/bash
echo "=== Test various endpoints bypassing Cloudflare ==="
echo "--- /users/sign_up ---"
curl -sI 'https://au.jora.com/users/sign_up' -m 10 2>/dev/null | head -5

echo "--- /users/password/new ---"
curl -sI 'https://au.jora.com/users/password/new' -m 10 2>/dev/null | head -5

echo "--- /users/confirmation/new ---"
curl -sI 'https://au.jora.com/users/confirmation/new' -m 10 2>/dev/null | head -5

echo "--- /j ---"
curl -sI 'https://au.jora.com/j' -m 10 2>/dev/null | head -5

echo "--- /j?q=test ---"
curl -sI 'https://au.jora.com/j?q=test' -m 10 2>/dev/null | head -5

echo "--- /api/v1 ---"
curl -sI 'https://au.jora.com/api/v1' -m 10 2>/dev/null | head -5

echo "--- /api/v1/jobs ---"
curl -sI 'https://au.jora.com/api/v1/jobs' -m 10 2>/dev/null | head -5

echo "--- /graphql ---"
curl -sI 'https://au.jora.com/graphql' -m 10 2>/dev/null | head -5

echo "--- /.well-known/security.txt ---"
curl -s 'https://au.jora.com/.well-known/security.txt' -m 10 2>/dev/null | head -10

echo "--- /sitemap.xml ---"
curl -s 'https://au.jora.com/sitemap.xml' -m 10 2>/dev/null | head -20

echo "--- /robots.txt ---"
curl -s 'https://au.jora.com/robots.txt' -m 10 2>/dev/null | head -30

echo "--- /manifest.json ---"
curl -sI 'https://au.jora.com/manifest.json' -m 10 2>/dev/null | head -5

echo "--- /favicon.ico ---"
curl -sI 'https://au.jora.com/favicon.ico' -m 10 2>/dev/null | head -5

echo "--- /service-worker.js ---"
curl -sI 'https://au.jora.com/service-worker.js' -m 10 2>/dev/null | head -5

echo "--- /job_messages.js ---"
curl -sI 'https://au.jora.com/job_messages.js' -m 10 2>/dev/null | head -5

echo "--- /email_alerts.js ---"
curl -sI 'https://au.jora.com/email_alerts.js' -m 10 2>/dev/null | head -5

#!/bin/bash
echo "=== Download latest JS from Wayback ==="
JS_URL="https://web.archive.org/web/2024/https://au.jora.com/assets/application-04024382391bb910584145d8113cf35ef376b55d125bb4516cebeb14ce788597.js"
curl -sL "$JS_URL" -o /tmp/jora-recon/js-analysis/application-latest.js -m 30 2>/dev/null
wc -c /tmp/jora-recon/js-analysis/application-latest.js

echo "=== Extract API endpoints from JS ==="
grep -oP '["'\'']/[a-zA-Z0-9_/\-]+["'\'']' /tmp/jora-recon/js-analysis/application-latest.js 2>/dev/null | sort -u | head -50

echo "=== Extract hardcoded URLs ==="
grep -oP 'https?://[a-zA-Z0-9._/\-?&=%:@]+' /tmp/jora-recon/js-analysis/application-latest.js 2>/dev/null | sort -u | head -50

echo "=== Extract tokens/secrets patterns ==="
grep -oiP '(api[_-]?key|secret|token|auth|password|csrf|session|nonce|access_key|private_key|client_secret)\s*[:=]\s*['"'"'"][^'"'"'"]+' /tmp/jora-recon/js-analysis/application-latest.js 2>/dev/null | head -30

echo "=== Extract meta/csrf tokens ==="
grep -oP 'meta\s+name="csrf-[^"]*"\s+content="[^"]*"' /tmp/jora-recon/js-analysis/application-latest.js 2>/dev/null | head -10

echo "=== Look for data attributes ==="
grep -oP 'data-[a-z-]+=["'\''][^"'"'']*["'\'']' /tmp/jora-recon/js-analysis/application-latest.js 2>/dev/null | sort -u | head -30

echo "=== Look for Stimulus controllers ==="
grep -oP 'data-controller=["'\''][^"'"'']*["'\'']' /tmp/jora-recon/js-analysis/application-latest.js 2>/dev/null | sort -u | head -20

echo "=== Look for fetch/XHR calls ==="
grep -oP '(fetch|XMLHttpRequest|\.ajax|\.get|\.post|\.put|\.delete|\.patch)\s*\([^)]*\)' /tmp/jora-recon/js-analysis/application-latest.js 2>/dev/null | head -20

echo "=== Look for WebSocket ==="
grep -oiP 'wss?://[a-zA-Z0-9._/\-]+' /tmp/jora-recon/js-analysis/application-latest.js 2>/dev/null | head -10

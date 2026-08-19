#!/bin/bash
echo "=== URLs in JS ==="
grep -oP 'https?://[a-zA-Z0-9._:/\-?&=%@]+' /tmp/jora-recon/js-analysis/application-full.js | sort -u

echo ""
echo "=== Path strings in JS ==="
grep -oP '["'"'"']/[a-zA-Z0-9_/.-]+["'"'"']' /tmp/jora-recon/js-analysis/application-full.js | sort -u | head -80

echo ""
echo "=== Secrets patterns ==="
grep -oiP '(api_key|apikey|secret|token|auth|password|csrf|session|nonce|access_key|private_key|client_secret|aws_access|aws_secret|s3_bucket|bucket)\s*[:=]\s*["'"'"'][^"'"'"']+["'"'"']' /tmp/jora-recon/js-analysis/application-full.js | head -30

echo ""
echo "=== Meta tags ==="
grep -oP 'meta\s+[^>]*name="[^"]*"[^>]*content="[^"]*"' /tmp/jora-recon/js-analysis/application-full.js | head -20

echo ""
echo "=== data-controller ==="
grep -oP 'data-controller="[^"]*"' /tmp/jora-recon/js-analysis/application-full.js | sort -u | head -20

echo ""
echo "=== fetch/ajax calls ==="
grep -oP '(fetch|XMLHttpRequest|\.ajax|\.getJSON|axios)\s*\([^)]*\)' /tmp/jora-recon/js-analysis/application-full.js | head -20

echo ""
echo "=== WebSocket ==="
grep -oiP 'wss?://[a-zA-Z0-9._/\-]+' /tmp/jora-recon/js-analysis/application-full.js | head -10

echo ""
echo "=== Environment/config ==="
grep -oiP '(Rails\.env|ENV\[|process\.env|config\.)[a-zA-Z0-9._\[\]"'"'"']+' /tmp/jora-recon/js-analysis/application-full.js | head -20

echo ""
echo "=== Interesting strings ==="
grep -oiP '(admin|debug|internal|staging|dev[.-]|test[.-]|backup|config|secret|key|password|credential)[a-zA-Z0-9._-]*' /tmp/jora-recon/js-analysis/application-full.js | sort -u | head -30

echo ""
echo "=== Stimulus/Turbo patterns ==="
grep -oP 'data-[a-z-]+="[^"]*"' /tmp/jora-recon/js-analysis/application-full.js | sort -u | head -30

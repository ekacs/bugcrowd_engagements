#!/bin/bash
echo "=== Download JS files from sign-in page ==="
curl -sL 'https://au.jora.com/assets/application_pack-eceee9c28c5a58505d6a2e627cf864f62adfce85653382300c27c8f21629b816.js' -m 30 2>/dev/null > /tmp/jora-recon/js-analysis/application_pack.js
wc -c /tmp/jora-recon/js-analysis/application_pack.js

curl -sL 'https://au.jora.com/assets/application-c86a3cf0f49a7463600383c6af1234b21edcab8ebd3c17b8fa88ba3e028afd12.js' -m 30 2>/dev/null > /tmp/jora-recon/js-analysis/application-main.js
wc -c /tmp/jora-recon/js-analysis/application-main.js

curl -sL 'https://au.jora.com/assets/stimulus-0e47a34f5389783522134491ac0529052a3d8e6b9e6e058bc478609e1a1ee70d.js' -m 30 2>/dev/null > /tmp/jora-recon/js-analysis/stimulus.js
wc -c /tmp/jora-recon/js-analysis/stimulus.js

echo ""
echo "=== Extract URLs from application_pack.js ==="
grep -oP 'https?://[a-zA-Z0-9._:/\-?&=%@]+' /tmp/jora-recon/js-analysis/application_pack.js | sort -u | head -50

echo ""
echo "=== Extract paths from application_pack.js ==="
grep -oP '["'"'"']/[a-zA-Z0-9_/.-]+["'"'"']' /tmp/jora-recon/js-analysis/application_pack.js | sort -u | head -80

echo ""
echo "=== Extract URLs from application-main.js ==="
grep -oP 'https?://[a-zA-Z0-9._:/\-?&=%@]+' /tmp/jora-recon/js-analysis/application-main.js | sort -u | head -50

echo ""
echo "=== Extract paths from application-main.js ==="
grep -oP '["'"'"']/[a-zA-Z0-9_/.-]+["'"'"']' /tmp/jora-recon/js-analysis/application-main.js | sort -u | head -80

echo ""
echo "=== Secrets in pack ==="
grep -oiP '(api[_-]?key|secret|token|auth|password|csrf|session|nonce|access_key|private_key|client_secret|aws_access|aws_secret|s3_bucket|bucket)\s*[:=]\s*["'"'"'][^"'"'"']+["'"'"']' /tmp/jora-recon/js-analysis/application_pack.js | head -20

echo ""
echo "=== Secrets in main ==="
grep -oiP '(api[_-]?key|secret|token|auth|password|csrf|session|nonce|access_key|private_key|client_secret|aws_access|aws_secret|s3_bucket|bucket)\s*[:=]\s*["'"'"'][^"'"'"']+["'"'"']' /tmp/jora-recon/js-analysis/application-main.js | head -20

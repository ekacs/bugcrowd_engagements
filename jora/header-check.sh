#!/bin/bash
echo "=== Subdomain Headers ==="
for host in employer-assets.jora.com assets.jora.com api.employer.jora.com production-logs.jora.com api.jora.com cdn.jora.com cdn1.jora.com global-lb.jora.com; do
  echo "--- $host ---"
  curl -sI "https://$host" -m 10 2>/dev/null | head -15
  echo ""
done

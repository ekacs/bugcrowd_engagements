#!/bin/bash
echo "=== Cross-Domain Auth Analysis ==="
echo "--- Facebook OAuth config ---"
curl -s 'https://au.jora.com/users/sign_in' -m 10 2>/dev/null | grep -oP 'href="[^"]*facebook[^"]*"' | head -5

echo "--- Google OAuth config ---"
curl -s 'https://au.jora.com/users/sign_in' -m 10 2>/dev/null | grep -oP 'href="[^"]*google[^"]*"' | head -5

echo "--- Apple Sign-In config ---"
curl -s 'https://au.jora.com/users/sign_in' -m 10 2>/dev/null | grep -oP 'href="[^"]*apple[^"]*"' | head -5

echo "--- Check OmniAuth endpoints ---"
curl -sI 'https://au.jora.com/users/auth/' -m 10 2>/dev/null | head -5

echo "--- Check SEEK landing ---"
curl -s 'https://au.jora.com/users/sign_in' -m 10 2>/dev/null | grep -oP '(seek\.com\.au|seek\.com|SEEK)' | head -5

echo ""
echo "=== Origin IP Discovery ==="
echo "--- SecurityTrails/HostSearch API check via public data ---"
curl -s 'https://api.hackertarget.com/hostsearch/?q=jora.com' -m 20 2>/dev/null | head -30

echo "--- DNS brute-force common origin names ---"
for name in origin origin1 origin2 origin-prod backup staging prod prod-web admin internal apps app api-backend web-b a www1 www2 nginx lb server old new; do
  echo "$name.jora.com: $(dig +short A $name.jora.com | tr '\n' ' ')"
done

echo ""
echo "=== Test direct IP access (Cloudflare bypass) ==="
echo "--- au.jora.com via direct IP with Host header ---"
curl -sk 'https://104.17.210.69/' -H 'Host: au.jora.com' -m 10 2>/dev/null | head -20

echo ""
echo "=== Check for .onion / alternate domains ==="
dig +short A www.jora.com.jora.com 2>/dev/null
dig +short CNAME www.jora.com 2>/dev/null

echo ""
echo "=== PTR records of Cloudflare IPs ==="
nslookup 104.17.210.69 2>/dev/null | head -5

echo ""
echo "=== Check jora email config ==="
dig +short MX jora.com 2>/dev/null

echo "--- Check for DKIM/SPF configuration subdomains ---"
dig +short TXT selector1._domainkey.jora.com 2>/dev/null
dig +short TXT selector2._domainkey.jora.com 2>/dev/null
dig +short TXT google._domainkey.jora.com 2>/dev/null
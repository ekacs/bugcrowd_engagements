#!/bin/bash
echo "=== DNS Records ==="
echo "--- TXT Records ---"
dig +short TXT jora.com
echo "--- DMARC ---"
dig +short TXT _dmarc.jora.com
echo "--- MX ---"
dig +short MX jora.com
echo "--- SPF ---"
dig +short TXT jora.com | grep -i spf
echo "--- NS ---"
dig +short NS jora.com
echo "--- SOA ---"
dig +short SOA jora.com
echo ""
echo "=== Interesting Subdomain DNS ==="
for sub in firefly production-firefly api.employer partner-feeds production-logs qa api assets employer-assets cdn cdn1 global-lb usw1 dev-emp-next emp-next dev-employer authentication-api; do
  echo "$sub.jora.com -> $(dig +short A $sub.jora.com 2>/dev/null | tr '\n' ' ')"
done

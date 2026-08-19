#!/bin/bash
echo "=== Wayback CDX Queries ==="
echo "--- Sensitive endpoints ---"
curl -s "https://web.archive.org/cdx/search/cdx?url=jora.com&matchType=domain&output=text&fl=original,statuscode&filter=statuscode:200&collapse=urlkey&limit=500" -m 30 2>/dev/null | tee /tmp/jora-recon/endpoints/wayback_all_200.txt | wc -l
echo "--- API endpoints ---"
curl -s "https://web.archive.org/cdx/search/cdx?url=jora.com&matchType=domain&output=text&fl=original,statuscode&filter=statuscode:200&collapse=urlkey&limit=1000" -m 30 2>/dev/null | grep -iE "admin|api|rpc|debug|upload|config|token|auth|login|secret|internal|pulse|vanity" | tee /tmp/jora-recon/endpoints/wayback_sensitive.txt | head -50
echo "--- JS files ---"
curl -s "https://web.archive.org/cdx/search/cdx?url=au.jora.com&matchType=prefix&output=text&fl=original,statuscode,mimetype&filter=statuscode:200&filter=mimetype:application/javascript&collapse=urlkey&limit=100" -m 30 2>/dev/null | tee /tmp/jora-recon/endpoints/wayback_js_au.txt | head -30
echo "--- Ruby/Rails artifacts ---"
curl -s "https://web.archive.org/cdx/search/cdx?url=jora.com&matchType=domain&output=text&fl=original,statuscode&filter=statuscode:200&collapse=urlkey&limit=500" -m 30 2>/dev/null | grep -iE "\.js$|\.json$|\.yaml$|\.xml$|\.env|\.rb|rails|rubocop|bundle" | tee /tmp/jora-recon/endpoints/wayback_tech.txt | head -30

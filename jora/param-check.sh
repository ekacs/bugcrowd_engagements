#!/bin/bash
echo "=== Parameter Analysis ==="
echo "--- URLs with tk parameter ---"
curl -s "https://web.archive.org/cdx/search/cdx?url=jora.com&matchType=domain&output=text&fl=original,statuscode&collapse=urlkey&limit=500" -m 30 2>/dev/null | grep -i "tk=" | head -20
echo ""
echo "--- URLs with sp parameter ---"
curl -s "https://web.archive.org/cdx/search/cdx?url=jora.com&matchType=domain&output=text&fl=original,statuscode&collapse=urlkey&limit=500" -m 30 2>/dev/null | grep -i "sp=" | head -20
echo ""
echo "--- URLs with surl parameter ---"
curl -s "https://web.archive.org/cdx/search/cdx?url=jora.com&matchType=domain&output=text&fl=original,statuscode&collapse=urlkey&limit=500" -m 30 2>/dev/null | grep -i "surl=" | head -20
echo ""
echo "--- URLs with redirect/callback params ---"
curl -s "https://web.archive.org/cdx/search/cdx?url=jora.com&matchType=domain&output=text&fl=original,statuscode&collapse=urlkey&limit=500" -m 30 2>/dev/null | grep -iE "redirect|callback|return_to|next|returnUrl" | head -20
echo ""
echo "--- Auth endpoints ---"
curl -s "https://web.archive.org/cdx/search/cdx?url=jora.com&matchType=domain&output=text&fl=original,statuscode&collapse=urlkey&limit=500" -m 30 2>/dev/null | grep -iE "sign_in|sign_up|oauth|session|token|password|reset" | head -20

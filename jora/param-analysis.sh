#!/bin/bash
echo "=== Wayback - Wayback URLs for parameter analysis ==="
curl -s "https://web.archive.org/cdx/search/cdx?url=jora.com&matchType=domain&output=text&fl=original,statuscode&collapse=urlkey&limit=1000" -m 60 2>/dev/null > /tmp/jora-recon/endpoints/wayback_all.txt
wc -l /tmp/jora-recon/endpoints/wayback_all.txt

echo ""
echo "=== URLs with query parameters ==="
grep "?" /tmp/jora-recon/endpoints/wayback_all.txt | head -50

echo ""
echo "=== Job URLs with parameters ==="
grep -E "/j\?|/job" /tmp/jora-recon/endpoints/wayback_all.txt | head -30

echo ""
echo "=== Auth/Session URLs ==="
grep -iE "sign_in|sign_up|session|token|auth|password|oauth|callback" /tmp/jora-recon/endpoints/wayback_all.txt | head -20

echo ""
echo "=== Redirect URLs ==="
grep -iE "redirect|return_to|next=|returnUrl|callback" /tmp/jora-recon/endpoints/wayback_all.txt | head -20

echo ""
echo "=== Upload endpoints ==="
grep -iE "upload|import|csv|file|document" /tmp/jora-recon/endpoints/wayback_all.txt | head -20

echo ""
echo "=== Admin/Debug ==="
grep -iE "admin|debug|console|log|internal|staging|dev" /tmp/jora-recon/endpoints/wayback_all.txt | head -20

echo ""
echo "=== Employer API ==="
grep -iE "employer|api" /tmp/jora-recon/endpoints/wayback_all.txt | head -20

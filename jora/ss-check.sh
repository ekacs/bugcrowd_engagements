#!/bin/bash
echo "=== SSL Certificate Check ==="
echo | openssl s_client -connect au.jora.com:443 -servername au.jora.com 2>/dev/null | openssl x509 -noout -text 2>/dev/null | head -60

#!/bin/bash
echo "=== Test discovered JS endpoints ==="
echo "--- /job/description/ ---"
curl -sI 'https://au.jora.com/job/description/' -m 10 2>/dev/null | head -5

echo "--- /sign_in_with_apple_sessions ---"
curl -sI 'https://au.jora.com/sign_in_with_apple_sessions' -m 10 2>/dev/null | head -5

echo "--- /sign_up/consent ---"
curl -sI 'https://au.jora.com/sign_up/consent' -m 10 2>/dev/null | head -5

echo "--- /rpc/tracking/authentication_modal ---"
curl -sI 'https://au.jora.com/rpc/tracking/authentication_modal' -m 10 2>/dev/null | head -5

echo ""
echo "=== Test with POST method ==="
echo "--- POST /rpc/job_searches ---"
curl -s -X POST 'https://au.jora.com/rpc/job_searches' -H 'Content-Type: application/json' -d '{}' -m 10 2>/dev/null | head -20

echo "--- POST /rpc/tracking/impression ---"
curl -s -X POST 'https://au.jora.com/rpc/tracking/impression' -H 'Content-Type: application/json' -d '{}' -m 10 2>/dev/null | head -20

echo ""
echo "=== Test saved_jobs.json with different methods ==="
echo "--- GET /account/saved_jobs.json ---"
curl -s 'https://au.jora.com/account/saved_jobs.json' -m 10 2>/dev/null | head -20

echo "--- POST /account/saved_jobs.json ---"
curl -s -X POST 'https://au.jora.com/account/saved_jobs.json' -H 'Content-Type: application/json' -d '{}' -m 10 2>/dev/null | head -20

echo ""
echo "=== Test job search with parameters ==="
echo "--- /j?q=test&l=Sydney ---"
curl -s 'https://au.jora.com/j?q=test&l=Sydney' -m 10 2>/dev/null | grep -oP 'action="[^"]*"' | head -5

echo "--- /j?tk=test123 ---"
curl -sI 'https://au.jora.com/j?tk=test123' -m 10 2>/dev/null | head -5

echo "--- /j?sp=test ---"
curl -sI 'https://au.jora.com/j?sp=test' -m 10 2>/dev/null | head -5

echo "--- /j?surl=http://evil.com ---"
curl -sI 'https://au.jora.com/j?surl=http://evil.com' -m 10 2>/dev/null | head -5

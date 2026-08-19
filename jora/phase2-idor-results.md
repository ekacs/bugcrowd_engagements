# Phase 2.2 IDOR Testing Results

**Date:** 2026-08-19
**Researcher:** gwansik@bugcrowdninja.com
**Status:** IN PROGRESS

---

## ✅ Login Successful

**Credentials:**
- Email: `gwansik@bugcrowdninja.com`
- Password: `J0raBounty2026!@#`
- User ID: `26035373` (from jsu cookie)

**Cookies Obtained:**
```
sol_id: d6ea0a0c-4f14-4e9e-b224-ff4223e007d1
jsu: --- :id: 26035373 :lr: 1787138108 :si: au
jora_user_session_token: eyJfcmFpbHMiOnsibWVzc2FnZSI6Il...
jora_user_sso: yGBhZcsSjWhaL7pgg8CMFU2-vOeo30tTV5AW5bcRYbc
_jobengine_session: azY2NEtnd053K3ZKbnNtSEJZTHQxOVZY...
```

---

## IDOR Testing Results

### Endpoints Tested

| Endpoint | Status | Notes |
|----------|--------|-------|
| `/account` | 200 | Settings page |
| `/account/saved_jobs` | 200 | Empty (no saved jobs) |
| `/account/saved_jobs.json` | 404 | Not found |
| `/users/edit` | 200 | Edit settings page |
| `/users/26035373` | 404 | User profile not accessible |
| `/users/1` | 404 | Sequential ID test |
| `/users/100` | 404 | Sequential ID test |
| `/users/1000` | 404 | Sequential ID test |

### Candidate API Endpoints

| Endpoint | Status | Notes |
|----------|--------|-------|
| `/candidate/onboarding` | 200 | Onboarding form |
| `/candidate/profile` | 200 | Redirects to onboarding |
| `/candidate/resume` | 500 | Internal Server Error |
| `/candidate/applications` | 500 | Internal Server Error |
| `/candidate/saved-jobs` | 502 | Bad Gateway |
| `/candidate/settings` | 500 | Internal Server Error |
| `/candidate/notifications` | 500 | Internal Server Error |
| `/candidate/job-alerts` | 500 | Internal Server Error |
| `/candidate/job-preferences` | 500 | Internal Server Error |
| `/candidate/skills` | 500 | Internal Server Error |
| `/candidate/experience` | 500 | Internal Server Error |
| `/candidate/education` | 500 | Internal Server Error |

### Other Endpoints

| Endpoint | Status | Notes |
|----------|--------|-------|
| `/rpc/job_searches` | 403 | Cloudflare challenge |
| `/rpc/tracking/impression` | 403 | Cloudflare challenge |
| `/rpc/tracking/adsense` | 403 | Cloudflare challenge |
| `/sign_in_with_apple_sessions` | 404 | Not found |
| `/sign_up/consent` | 200 | Settings page |
| `/manifest.json` | 200 | PWA manifest |
| `/robots.txt` | 200 | Robots file |

---

## Architecture Findings

### API Gateway + Envoy Proxy
- Headers: `apigw-requestid`, `x-envoy-upstream-service-time`
- Content-Type: `application/json` for API responses
- Error format: `{"message":"Internal Server Error"}`

### Job ID Format
Job listings use UUID-based IDs (not sequential):
- `/job/IT-Help-Desk-62c9dd6401d18ac7347aa98711433a64`
- `/job/IT-Technician-e611783b51b63d19f083830578059e4a`
- `/job/Technical-Support-5b2ebb5eea3e28934747dd809944d242`

**IDOR Risk:** LOW - UUIDs are not guessable

### User ID Format
- User ID: `26035373` (numeric, potentially sequential)
- `sol_id`: UUID format

**IDOR Risk:** MEDIUM - User ID is numeric but not directly accessible via API

---

## Mass Assignment Testing

**Endpoint:** `PATCH /users`

| Payload | Status | Result |
|---------|--------|--------|
| `{admin: true}` | 500 | Blocked |
| `{role: 'admin'}` | 500 | Blocked |
| `{is_admin: true}` | 500 | Blocked |
| `{user_type: 'admin'}` | 500 | Blocked |
| `{privilege: 'admin'}` | 500 | Blocked |

**Conclusion:** Server blocks mass assignment attempts with 500 errors.

---

## Password Reset Testing

**Endpoint:** `POST /users/password`

| Email | Status | Result |
|-------|--------|--------|
| gwansik@bugcrowdninja.com | 200 | No user enumeration |
| nonexistent@evil.com | 200 | No user enumeration |
| admin@jora.com | 200 | No user enumeration |
| test@test.com | 200 | No user enumeration |

**Conclusion:** No user enumeration vulnerability found. All responses return 200.

---

## Summary of Findings

### ✅ Positive Findings
1. **Login successful** - Account created and accessible
2. **No user enumeration** - Password reset returns same response for all emails
3. **UUID-based job IDs** - Not guessable, low IDOR risk

### ⚠️ Potential Issues
1. **500 errors on candidate API** - Multiple endpoints return Internal Server Error
2. **Cloudflare challenge on RPC** - `/rpc/*` endpoints blocked by WAF
3. **Mass assignment blocked** - Server returns 500 for privilege escalation attempts

### ❌ No IDOR Found
- User IDs are not directly accessible via API
- Job IDs use UUIDs (not sequential)
- Profile endpoints redirect to onboarding

---

## Next Steps

1. **Test OAuth flow** - Account takeover via OAuth linking
2. **Test job save/apply** - IDOR on job operations
3. **Test cross-region access** - au → us → hk
4. **Test API endpoints** - Find hidden API routes

---

## Screenshots

- Edit settings page: `.playwright-mcp\page-2026-08-19T11-28-17-964Z.png`
- Password reset page: `.playwright-mcp\page-2026-08-19T11-29-20-296Z.yml`

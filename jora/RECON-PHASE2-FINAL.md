# Jora.com Bug Bounty Reconnaissance - Phase 2 COMPLETE REPORT
## Date: 2026-08-18

---

# EXECUTIVE SUMMARY

Target: jora.com (job search aggregator, owned by SEEK)
Status: **Auth pages bypass Cloudflare WAF challenge** - primary attack surface
Tech: Ruby on Rails + Stimulus.js + Cloudflare + AWS (CloudFront, S3) + Proofpoint (MX)

---

# CRITICAL FINDINGS

## 1. CLOUDFLARE WAF BYPASS ON AUTH/ACCOUNT ENDPOINTS [HIGH]

### Bypassable - NO Cloudflare challenge (HTTP 200):
```
/users/sign_in              - Login page
/users/sign_up              - Registration page (open - registration active!)
/users/password/new         - Password reset
/users/confirmation/new     - Email confirmation
/sign_up/consent            - Registration consent (302 -> sign_up)
/manifest.json              - PWA manifest (200 JSON)
/robots.txt                 - Full robots config
/.well-known/security.txt   - 404
```

### Blocked by Cloudflare Managed Challenge (403):
```
/j                        - Job search
/j?q=test                 - All /j/* endpoints
/rpc/*                    - RPC endpoints
/job/description/         - Job descriptions
/job/search               - Job search
```

### Bypass Significance:
These auth endpoints expose an open registration + login flow that IS testable without
Cloudflare challenge. This is the PRIMARY attack surface.

---

## 2. SIGN-UP REGISTRATION OPEN - MASS ASSIGNMENT TEST SURFACE
### Endpoint: POST /users
```
Form: <form class="new_user" id="new_user" action="/users" method="post">
Fields: email, password, authenticity_token, user[email], user[password]
```
- Registration is open (no invitation required)
- CSRF token exposed in HTML
- **Mass assignment test surface**: user[admin], user[role], user[site_id]

---

## 3. SAVED_JOBS JSON API (IDOR CANDIDATE)
### Endpoint: /account/saved_jobs.json
- Requires auth (returns JSON error)
- Behind Cloudflare BUT returns 401 not challenge when unauthenticated
- **Interesting**: returns real 4xx (not challenge) when unauthenticated
- Possible IDOR: mutate `sol_id`/session to access other users' saved_jobs

---

## 4. OPEN REDIRECT - return_to PARAMETER (Mitigated?)
### Tested:
- ?return_to=https://evil.com   -> sanitized, form action=/users/sign_in
- ?return_to=//evil.com         -> sanitized
- ?return_to=/users/sign_up../../../evil -> sets user_return_to cookie but sanitized
- ?return_to on OAuth -> 404

### user_return_to COOKIE (new find):
```
Set-Cookie: user_return_to=eyJfcmFpbHMiOnsibWVzc2FnZSI6...--eb288101432f7df01757162a99124ca00ee97d51
```
This is a Rails signed cookie storing the return_to URL. **Potential signed-cookie
forgery/SECRET_KEY_BASE test surface.**

---

## 5. SESSION COOKIE STRUCTURE (jsu - YAML)
```
jsu (YAML): ---\n:id: <uuid>\n:lr: <unix>\n:lv:\n:cv: <unix>\n:si: au\n:email:
- sol_id: UUID - PERSISTENT identifier (expires 2027)
- _jobengine_session: Rails authenticated_session (base64-signed)
- The jsu cookie is set on EVERY request (including 403 challenge pages)
```

### Session Analysis:
- sol_id = UUID v4 - random; no enumeration risk from this alone
- jsu YAML - could be deserialization target if parsed with YAML.load (needs auth context)
- _jobengine_session = signed Rails cookie - standard Rails protection

---

## 6. OMNIAUTH / OAUTH CONFIGURATION
### Providers: Facebook, Google, (Apple JS in head)
```
/users/auth/facebook?asp=header_sign_in (in-page POST)
/users/auth/google_oauth2?asp=header_sign_in
```
- Cookie: `asp` param appears to be "auth member" attribution
- No rate limiting observed
- **Account takeover surface**: OAuth account linking per email - NEED to test
login with a victim email that has OAuth already connected.

---

## 7. MAIL/DNS INFRASTRUCTURE
```
MX: mxb-002a9501.gslb.pphosted.com, mxa-002a9501.gslb.pphosted.com (Proofpoint)
DKIM: k=rsa; p=MIGfMA... (selector1 provider key)
- Proofpoint = email security (inbound history retention could reveal origin)
```

---

## 8. ORIGIN IP DISCOVERY - NOT YET FOUND
- All 104.17.x.x = Cloudflare
- No hostsearch IP leak (all Cloudflare)
- cdn/cdn1/global-lb return 526/502 (Cloudflare SSL/backend) - origin possibly
  directly reachable on 526 partition
- Test direct Cloudflare 104.17.210.69/211.69 = 403 CF-denied (bad host)
- NO origin IP discovered yet via DNS/SSL/HostSearch

### NEXT-LEVEL ORIGIN IP ATTEMPTS:
- Monitor email headers (test@... from au.jora.com) for X-Related data / X-Orig
- Check SEEK/JobsDB Infrastructure: partner-feeds.jora.com, production-firefly.jora.com
- Check for older DNS: A record history on SecurityTrails (needs API token)

---

## 9. HIDDEN RPC ENDPOINTS (robots.txt)
```
/rpc/
/rpc/job_searches
/rpc/tracking/adsense
/rpc/tracking/impression
/rpc/tracking/authentication_modal
```
Put in robots.txt - these live in DEP but WAF-challenged.

---

## 10. JS FILES DISCOVERED - NO SECRETS
- application.js (pre-pack webpack)
- stimulus.js
- All sealed; no tokens found; internal API paths only (saved_jobs.json etc.)

---

# ACTIONABLE ATTACK VECTORS (Next Steps)

### P1 - Register + Mass Assignment
1. Register test user on /users/sign_up
2. Intercept sign_up POST, change user[site_id], user[role], user[admin]
3. Check response for mass-assignment

### P1 - IDOR on saved_jobs.json
4. After registering, list saved_jobs; change cookie sol_id/uuid to another user's
5. Check if saved jobs IDs are enumerable

### P1 - Session Forgery / user_return_to
6. Attempt to crack `user_return_to` signed cookie through Blowfish/HS256 analysis
7. Try setting user_return_to to a malicious URL to test XSS/redirect after login

### P2 - OAuth Account Linking
8. Log in with victim email via Google OAuth
9. Test whether existing account creds (password/email) are linked = ATO

### P2 - Rate-Limit / Auth Bruteforce
10. Test /users/sign_in and /users/password brute-force without blocking
11. Test reset token predictable entry

## INFRA: Origin IP via DNS history / Emails
12. Check DNS history for non-CF old A records (via crt.sh, SecurityTrails, Censys)
13. Test a DNS zone transfer (likely locked)
14. Get email pertaining to registered user for header analysis

---

# FILES / OUTPUTS
/tmp/jora-recon/recon-phase2-report.pdf (this file)
/tmp/jora-recon/js-analysis/*.js
/tmp/jora-recon/endpoints/*.txt
/tmp/jora-recon/live_hosts.txt
/tmp/jora-recon/subdomains_*.txt
/tmp/jora-recon/RECON-PHASE2-REPORT.md
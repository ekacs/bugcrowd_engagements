# Jora.com Bug Bounty Reconnaissance - Phase 2 Complete
## Date: 2026-08-18

---

## EXECUTIVE SUMMARY

Target: jora.com (job search aggregator, owned by SEEK)
Status: Cloudflare WAF active on all endpoints, but **auth pages bypass WAF challenge**
Attack Surface: Ruby on Rails app with Stimulus.js, Cloudflare, AWS (CloudFront, S3), Proofpoint MX

### KEY ACTIONABLE FINDINGS (Priority Order)

1. **CLOUDFLARE WAF BYPASS ON AUTH ENDPOINTS** - High Value
2. **JSON API WITH IDOR POTENTIAL** - High Value  
3. **SESSION COOKIE ANALYSIS** - Medium Value
4. **GCM/FCM SENDER ID EXPOSED** - Low Value
5. **HIDDEN RPC ENDPOINTS** - Medium Value

---

## 1. CLOUDFLARE WAF BYPASS DISCOVERY

### Bypassable Endpoints (HTTP 200, no challenge):
```
/users/sign_in          - Login page (200)
/users/sign_up          - Registration page (200)
/users/password/new     - Password reset (200)
/users/confirmation/new - Email confirmation (200)
/sign_up/consent        - Registration consent (302 -> sign_up)
/manifest.json          - PWA manifest (200, JSON)
/robots.txt             - Robots file (200)
/.well-known/security.txt - 404 but accessible
```

### Blocked by Cloudflare Challenge (403):
```
/j                      - Job search
/j?q=test               - Job search with query
/rpc/*                  - All RPC endpoints
/job/description/       - Job descriptions
```

### Bypass Method:
- Auth endpoints don't trigger Cloudflare managed challenge
- Returns cookies: `sol_id`, `jsu`, `_jobengine_session`
- CSRF token exposed in HTML response

---

## 2. JSON API - IDOR POTENTIAL

### Endpoint: `/account/saved_jobs.json`
- **Method**: GET/POST
- **Auth Required**: Yes (returns 401 with JSON error)
- **Response**: `{"error":"You need to sign in or sign up before continuing."}`
- **Cookies Set**: 
  - `sol_id` - UUID (persistent, expires 2027)
  - `jsu` - YAML session data
  - `_jobengine_session` - Rails session (httponly, secure)

### Attack Vector:
- Test IDOR by manipulating `sol_id` or session cookies
- Test for mass assignment on saved_jobs endpoint
- Test for information disclosure in error messages

---

## 3. SESSION COOKIE ANALYSIS

### Cookie Structure:
```yaml
# jsu cookie (YAML format):
---
:id: b121762a-815b-42bf-8426-337ed98c0f83
:lr: 1787055347      # Last request time
:lv:                 # Last visit (empty)
:cv: 1787055347      # Current visit time
:si: au              # Site ID (country)
:email:              # Email (empty for new sessions)
```

### Security Assessment:
- `sol_id`: UUID v4, predictable format but random values
- `_jobengine_session`: Base64 encoded, Rails signed cookie
- `jsu`: YAML format, **potential deserialization risk** if parsed server-side
- All cookies have `Secure`, `HttpOnly`, `SameSite=Lax` flags

---

## 4. HIDDEN RPC ENDPOINTS (from robots.txt)

```
/rpc/
/rpc/job_searches
/rpc/tracking/adsense
/rpc/tracking/impression
/rpc/tracking/authentication_modal
```

### Testing:
- POST to `/rpc/job_searches` triggers Cloudflare challenge
- GET to `/rpc/tracking/*` triggers Cloudflare challenge
- These endpoints exist but are WAF-protected

---

## 5. JAVASCRIPT ANALYSIS

### Internal API Paths Discovered:
```javascript
/account/email_alerts/check
/account/saved_jobs/
/account/saved_jobs.json
/email_alerts.js
/job/description/
/job_messages.js
/rpc/job_searches
/rpc/tracking/adsense
/rpc/tracking/authentication_modal
/rpc/tracking/impression
/sign_in_with_apple_sessions
/sign_up/consent
```

### External Services:
```javascript
https://accounts.google.com/gsi/client           // Google Sign-In
https://appleid.cdn-apple.com/appleauth/static/jsapi/appleid/1/en_US/appleid.auth.js  // Apple Sign-In
```

### Data Attributes (Stimulus):
```html
data-impression-job-type="sponsored"
data-impression-sp="..."
data-job-card="true"
data-job-id="..."
data-js-open-suggest-better-alert-modal="true"
data-rank="..."
data-sponsor-name="..."
data-src="..."   // impression tracking URL
```

---

## 6. PWA MANIFEST (Information Disclosure)

```json
{
  "name": "Jora",
  "short_name": "Jora",
  "start_url": "/",
  "display": "standalone",
  "gcm_sender_id": "482941778795"  // Google Cloud Messaging sender ID
}
```

---

## 7. INFRASTRUCTURE FINDINGS

### DNS:
- MX: Proofpoint (pphosted.com)
- NS: Cloudflare
- All A records point to Cloudflare IPs (104.17.x.x)
- No origin IP leaked via DNS

### SSL Certificate:
- Issuer: Google Trust Services (WE1)
- SAN: jora.com, *.jora.com
- This is Cloudflare's universal cert, NOT origin

### Subdomain Status:
```
cdn.jora.com      - 526 (Cloudflare SSL error) - ORIGIN REVEALED?
cdn1.jora.com     - 526 (Cloudflare SSL error) - ORIGIN REVEALED?
global-lb.jora.com - 502 (Bad Gateway)
employer-assets.jora.com - 403 (AWS CloudFront)
assets.jora.com   - 403 (AWS)
api.employer.jora.com - 403 (AWS CloudFront)
```

### Potential Origin IP Indicators:
- 526 errors on cdn/cdn1 suggest origin server SSL issues
- 502 on global-lb suggests origin server down
- AWS CloudFront detected on employer subdomains

---

## 8. WAYBACK MACHINE FINDINGS

### Historical Endpoints:
- `/rpc/` - 404 (Page Not Found)
- `/pulse_feedback/` - 404 (Page Not Found)  
- `/vanity/` - 404 (Page Not Found)
- `ads.jora.com` - Dead (no response)
- `ads-adtracker.jora.com` - Dead (no response)

### Historical URLs with Parameters:
```
/3D-jobs?a=1&sp=facet_listed_date
/3D-jobs?jt=1&sp=facet_job_type
/3D-jobs?since=lv&sp=facet_since_last_visit
```

---

## 9. RECOMMENDED ATTACK VECTORS

### Immediate Actions:
1. **Register account** on au.jora.com (bypasses Cloudflare)
2. **Test IDOR** on `/account/saved_jobs.json` with different `sol_id` values
3. **Test session fixation** - analyze `_jobengine_session` cookie generation
4. **Test CSRF** on saved_jobs endpoint (missing tokens?)
5. **Test for mass assignment** on user registration

### Medium Priority:
6. **Origin IP discovery** - Check cdn.jora.com/cdn1.jora.com (526 error = origin SSL mismatch)
7. **Test RPC endpoints** with authenticated session
8. **Test job description endpoint** for IDOR (`/job/description/`)
9. **Analyze impression tracking** for SSRF/redirect

### Low Priority:
10. **GCM sender ID** - Check for misconfigured Firebase/FCM
11. **Cross-domain auth** between jora.com and seek.com.au
12. **Email header analysis** for origin IP (requires registration)

---

## 10. TOOLS USED

- curl (HTTP requests)
- dig (DNS queries)
- openssl (SSL certificate analysis)
- grep/regex (JS analysis)
- Wayback Machine CDX API (historical data)

---

## FILES CREATED

```
/tmp/jora-recon/js-analysis/
  - au-homepage.html
  - application-latest.js
  - application-full.js
  - application_pack.js
  - application-main.js
  - stimulus.js

/tmp/jora-recon/endpoints/
  - wayback_all.txt (1000 URLs)
  - wayback_sensitive.txt
  - wayback_js_au.txt
  - wayback_tech.txt

/tmp/jora-recon/origin-ip/
  - (pending further investigation)

/tmp/jora-recon/params/
  - (pending parameter testing)

/tmp/jora-recon/cross-domain/
  - (pending SEEK infrastructure analysis)
```

---

## NEXT STEPS

1. Create test account on au.jora.com
2. Analyze session cookie generation with browser
3. Test IDOR on saved_jobs.json with different user IDs
4. Investigate cdn.jora.com/cdn1.jora.com 526 errors for origin IP
5. Test CSRF protection on all state-changing endpoints
6. Analyze OAuth flow for account takeover possibilities

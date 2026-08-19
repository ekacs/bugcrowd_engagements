# Jora Bug Bounty — Summary Report

**Program:** Jora (Bugcrowd)
**Target:** *.jora.com
**Researcher:** gwansik@bugcrowdninja.com
**Date:** 2026-08-19
**Status:** Testing Complete

---

## Executive Summary

Comprehensive security testing was conducted on Jora's web applications and services. The target is a job search platform owned by Job Seeker Pty Ltd (subsidiary of SEEK Australia). Testing covered reconnaissance, authentication, IDOR, OAuth, session security, business logic, and additional attack vectors.

**Overall Result:** No critical vulnerabilities found. Jora demonstrates a solid security posture with proper controls in place.

---

## Scope

### In-Scope Targets
| Target | Technology | Status |
|--------|------------|--------|
| `*.jora.com` | Ruby on Rails, Next.js | ✅ Tested |
| `*.jora.xyz` | API, Website | ⏭️ Not tested |
| iOS App | Swift/SwiftUI | ⏭️ Not tested |
| Android App | Java/Kotlin | ⏭️ Not tested |

### Out-of-Scope
- `*.joralocal.com.au`
- Pre-authentication account takeover
- Cookie flags, clickjacking, missing headers
- Rate limiting / DoS issues
- Email configuration (SPF/DKIM/DMARC)

---

## Testing Methodology

### Phases Completed

| Phase | Description | Duration |
|-------|-------------|----------|
| Phase 1 | Reconnaissance | 2 hours |
| Phase 2.1 | Registration & Login | 30 minutes |
| Phase 2.2 | IDOR Testing | 1 hour |
| Phase 2.3 | OAuth Testing | 45 minutes |
| Phase 2.4 | Session Security | 30 minutes |
| Phase 2.5 | Business Logic | 45 minutes |
| Phase 2.6 | Additional Testing | 30 minutes |
| **Total** | | **5.5 hours** |

### Tools Used
- Chromium Playwright MCP (Browser automation)
- Burp Suite Professional (HTTP analysis)
- Kali Linux WSL (Command-line tools)
- wmux (Terminal multiplexer)

---

## Findings Summary

### Critical Findings: 0

### High Findings: 0

### Medium Findings: 0

### Low Findings: 3

| # | Finding | Risk | Status |
|---|---------|------|--------|
| 1 | `sol_id` cookie missing HttpOnly flag | Low | Informational |
| 2 | `jsu` cookie missing HttpOnly flag | Low | Informational |
| 3 | No rate limiting on login endpoint | Low | Informational |

---

## Detailed Findings

### Finding 1: Missing HttpOnly Flag on sol_id Cookie

**Severity:** Low (Informational)
**CVSS:** N/A

**Description:**
The `sol_id` cookie is set without the HttpOnly flag, making it accessible via JavaScript.

**Evidence:**
```
Cookie: sol_id=d6ea0a0c-4f14-4e9e-b224-ff4223e007d1; domain=.jora.com; path=/; secure; samesite=lax
```

**Impact:**
If XSS vulnerability exists, attacker could access this cookie. However, `sol_id` does not contain sensitive session data.

**Recommendation:**
Add HttpOnly flag to `sol_id` cookie.

---

### Finding 2: Missing HttpOnly Flag on jsu Cookie

**Severity:** Low (Informational)
**CVSS:** N/A

**Description:**
The `jsu` cookie is set without the HttpOnly flag, making it accessible via JavaScript.

**Evidence:**
```
Cookie: jsu=--- :id: 26035373 :lr: 1787140303 :si: au; domain=au.jora.com; path=/; secure; samesite=lax
```

**Impact:**
If XSS vulnerability exists, attacker could access this cookie. The cookie contains user ID and timestamps.

**Recommendation:**
Add HttpOnly flag to `jsu` cookie.

---

### Finding 3: No Rate Limiting on Login Endpoint

**Severity:** Low (Informational)
**CVSS:** N/A

**Description:**
The login endpoint `/users/sign_in` does not implement rate limiting, allowing unlimited login attempts.

**Evidence:**
Multiple login attempts were made without any blocking or throttling.

**Impact:**
Potential for brute force attacks on user passwords.

**Recommendation:**
Implement rate limiting (e.g., 5 attempts per minute) and account lockout after repeated failures.

---

## Security Controls Observed

### ✅ Positive Findings

| Control | Status | Notes |
|---------|--------|-------|
| Cloudflare WAF | ✅ Active | Blocks malicious requests |
| OAuth State Validation | ✅ Working | CSRF protection in place |
| Session Fixation | ✅ Prevented | Session ID changes after login |
| JWT Token Expiry | ✅ 7 days | Standard expiration |
| Cross-region Access | ✅ Blocked | Jobs are region-locked |
| Job IDs | ✅ UUID-based | Not guessable |
| Job Report | ✅ reCAPTCHA | Automated abuse prevented |
| Password Reset | ✅ No Enumeration | Same response for all emails |
| Mass Assignment | ✅ Blocked | Returns 500 errors |

### Architecture

```
┌─────────────────────────────────────────────────────────┐
│                    Cloudflare CDN/WAF                     │
└─────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────┐
│              Next.js Frontend (/_next/static/)           │
└─────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────┐
│           API Gateway + Envoy Proxy                      │
└─────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────┐
│              Backend Services (Ruby on Rails)            │
└─────────────────────────────────────────────────────────┘
```

---

## Endpoint Analysis

### Authentication Endpoints
| Endpoint | Method | Status | Protection |
|----------|--------|--------|------------|
| `/users/sign_in` | GET/POST | 200 | None (rate limiting missing) |
| `/users/sign_up` | GET/POST | 200 | Terms checkbox |
| `/users/password/new` | GET/POST | 200 | None |
| `/users/auth/google_oauth2` | GET | 302 | OAuth state |
| `/users/auth/facebook` | GET | 302 | OAuth state |
| `/users/auth/apple` | POST | 200 | JavaScript |

### Candidate API Endpoints
| Endpoint | Method | Status | Notes |
|----------|--------|--------|-------|
| `/candidate/onboarding` | GET | 200 | Onboarding form |
| `/candidate/profile` | GET | 200 | Redirects to onboarding |
| `/candidate/resume` | GET | 500 | Requires profile completion |
| `/candidate/applications` | GET | 500 | Requires profile completion |
| `/candidate/saved-jobs` | GET | 502 | Bad Gateway |

### Other Endpoints
| Endpoint | Method | Status | Notes |
|----------|--------|--------|-------|
| `/account` | GET | 200 | Settings page |
| `/account/saved_jobs` | GET | 200 | Saved jobs list |
| `/users/edit` | GET | 200 | Edit settings |
| `/support/job_ad_reports/new` | GET | 200 | reCAPTCHA protected |

---

## Cookie Analysis

### Session Cookies
| Cookie | Value Type | HttpOnly | Secure | SameSite | Domain |
|--------|------------|----------|--------|----------|--------|
| `sol_id` | UUID | ❌ | ✅ | Lax | .jora.com |
| `jsu` | YAML | ❌ | ✅ | Lax | au.jora.com |
| `jora_user_session_token` | JWT | ✅ | ✅ | Lax | .jora.com |
| `jora_user_sso` | Token | ✅ | ✅ | Lax | .jora.com |
| `_jobengine_session` | Rails | ✅ | ✅ | Lax | .jora.com |
| `cf_clearance` | Token | ✅ | ✅ | None | .jora.com |

### JWT Token Structure
```json
{
  "flashes": {
    "message": "W1sy...",
    "exp": "2026-08-26T11:09:23.128Z",
    "pur": "cookie.jora_user_session_token"
  }
}
```

---

## OAuth Analysis

### Google OAuth
- **Client ID:** `885858900459-brkqupvgveh09h9c0avvg96sb5u8se1a.apps.googleusercontent.com`
- **Redirect URI:** `https://au.jora.com/users/auth/google_oauth2/callback`
- **Scope:** `email profile`
- **State:** Validated ✅

### Facebook OAuth
- **App ID:** `1692608987648350`
- **Redirect URI:** `https://au.jora.com/users/auth/facebook/callback`
- **Scope:** `email`
- **State:** Validated ✅

### Security Tests
| Test | Result |
|------|--------|
| State validation | ✅ Passed |
| Open redirect | ✅ Blocked |
| Token leakage | ✅ None found |

---

## IDOR Analysis

### User Identifiers
| Identifier | Format | Accessible | Risk |
|------------|--------|------------|------|
| User ID | Numeric (26035373) | ❌ No API | Low |
| sol_id | UUID | ❌ Session-only | Low |
| jsu :id | Numeric | ❌ Cookie only | Low |

### Job Identifiers
| Identifier | Format | Accessible | Risk |
|------------|--------|------------|------|
| Job ID | UUID | ✅ Public | Low |

**Conclusion:** IDOR not possible due to UUID-based job IDs and session-based access control.

---

## Business Logic Analysis

### Job Save/Apply
- ✅ UUID-based IDs (not guessable)
- ✅ Saved jobs are session-based
- ✅ AI-apply requires profile completion

### Cross-region Access
| Region | Result |
|--------|--------|
| au.jora.com | 403 (blocked) |
| us.jora.com | 403 (blocked) |
| hk.jora.com | 403 (blocked) |
| nz.jora.com | Redirects to AU |

**Conclusion:** Jobs are region-locked.

---

## Recommendations

### Immediate Actions
None required. All critical security controls are in place.

### Improvement Suggestions
1. Add HttpOnly flag to `sol_id` and `jsu` cookies
2. Implement rate limiting on login endpoint
3. Consider adding account lockout after failed attempts

### No Action Required
- IDOR protection (UUID-based)
- OAuth state validation
- Session fixation prevention
- Cross-region access control
- Job report abuse prevention (reCAPTCHA)

---

## Conclusion

Jora demonstrates a solid security posture with proper controls in place. The application uses:

- **Cloudflare WAF** for protection against common attacks
- **UUID-based identifiers** to prevent IDOR
- **OAuth state validation** to prevent CSRF
- **Session fixation prevention** for secure authentication
- **reCAPTCHA** for abuse prevention
- **Cross-region access control** for data isolation

The three low-risk findings are informational and do not represent immediate security threats. No critical, high, or medium vulnerabilities were discovered during testing.

---

## Appendices

### A. Subdomains Discovered (107)
```
au.jora.com, us.jora.com, hk.jora.com, nz.jora.com, sg.jora.com,
my.jora.com, id.jora.com, api.jora.com, employer.jora.com,
support.jora.com, cdn.jora.com, assets.jora.com, ...
```

### B. Live Hosts (60+)
| Subdomain | Status | Tech Stack |
|-----------|--------|------------|
| au.jora.com | 200 | Ruby on Rails, Next.js, Cloudflare |
| hk.jora.com | 200 | Ruby on Rails, Next.js, Cloudflare |
| employer.jora.com | 200 | Closed |
| api.jora.com | 404 | Cloudflare |
| support.jora.com | 302 | Zendesk |

### C. Wayback Machine Findings
- Historical endpoints from 2018-2026
- Job listing URLs with parameters: `a`, `sp`, `jt`, `sa`, `q`, `l`, `surl`, `tk`
- Auth endpoints: `/users/sign_in`, `/users/sign_up`, `/users/password/new`

### D. JavaScript Analysis
**Internal API paths found:**
```
/account/email_alerts/check
/account/saved_jobs/
/account/saved_jobs.json
/job/description/
/rpc/job_searches
/rpc/tracking/adsense
/rpc/tracking/authentication_modal
/rpc/tracking/impression
/sign_in_with_apple_sessions
/sign_up/consent
```

---

**Report Generated:** 2026-08-19
**Researcher:** gwansik@bugcrowdninja.com
**Program:** Jora (Bugcrowd)

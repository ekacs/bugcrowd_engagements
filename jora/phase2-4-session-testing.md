# Phase 2.4 Session Security Testing — Jora

**Date:** 2026-08-19
**Researcher:** gwansik@bugcrowdninja.com
**Target:** *.jora.com (Bugcrowd Program)

---

## Testing Plan

1. **Session Cookie Analysis** — Decode and analyze cookies
2. **Session Fixation** — Test if session ID changes after login
3. **Cookie Security** — Check flags (HttpOnly, Secure, SameSite)
4. **JWT Token Analysis** — Decode and analyze JWT
5. **Session Timeout** — Test session expiration

---

## Testing Progress

### 1. Session Cookie Analysis

**Cookies Obtained:**
```
sol_id: d6ea0a0c-4f14-4e9e-b224-ff4223e007d1
jsu: --- :id: 26035373 :lr: 1787138108 :si: au
jora_user_session_token: eyJfcmFpbHMiOnsibWVzc2FnZSI6Il...
jora_user_sso: yGBhZcsSjWhaL7pgg8CMFU2-vOeo30tTV5AW5bcRYbc
_jobengine_session: azY2NEtnd053K3ZKbnNtSEJZTHQxOVZY...
```

### 2. Cookie Security Flags

| Cookie | HttpOnly | Secure | SameSite | Domain |
|--------|----------|--------|----------|--------|
| `sol_id` | ❌ No | ✅ Yes | Lax | .jora.com |
| `jsu` | ❌ No | ✅ Yes | Lax | au.jora.com |
| `jora_user_session_token` | ✅ Yes | ✅ Yes | Lax | .jora.com |
| `jora_user_sso` | ✅ Yes | ✅ Yes | Lax | .jora.com |
| `_jobengine_session` | ✅ Yes | ✅ Yes | Lax | .jora.com |
| `cf_clearance` | ✅ Yes | ✅ Yes | None | .jora.com |
| `__cf_bm` | ✅ Yes | ✅ Yes | None | .jora.com |

**Issues Found:**
1. `sol_id` — Missing HttpOnly (accessible via JavaScript)
2. `jsu` — Missing HttpOnly (accessible via JavaScript)

**Risk:** LOW — These cookies don't contain sensitive session data

### 3. JWT Token Analysis

**Token Structure:**
```
eyJfcmFpbHMiOnsibWVzc2FnZSI6Ilcxc3lOakF6TlRNM00xMHNJbk5SVUdKdGMxWmZjRE40TlhOdU1rTk9kSHB0SWl3aU1UYzROekV6TnpjMk15NHhNamd4TlRnaVhRPT0iLCJleHAiOiIyMDI2LTA4LTI2VDExOjA5OjIzLjEyOFoiLCJwdXIiOiJjb29raWUuam9yYV91c2VyX3Nlc3Npb25fdG9rZW4ifX0=
```

**Decoded Payload:**
```json
{
  "flashes": {
    "message": "W1sy...",
    "exp": "2026-08-26T11:09:23.128Z",
    "pur": "cookie.jora_user_session_token"
  }
}
```

**Analysis:**
- Token expires in 7 days
- Contains flash messages
- Used for session tracking

### 4. Session Fixation Test

**Before Login:**
- `_jobengine_session`: Not set

**After Login:**
- `_jobengine_session`: New value set

**Conclusion:** Session ID changes after login ✅ (No session fixation)

### 5. Session Timeout

**Token Expiry:** 7 days (2026-08-26)
**Conclusion:** Standard session timeout
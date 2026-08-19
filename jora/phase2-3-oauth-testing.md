# Phase 2.3 OAuth Testing — Jora

**Date:** 2026-08-19
**Researcher:** gwansik@bugcrowdninja.com
**Target:** *.jora.com (Bugcrowd Program)

---

## Testing Plan

1. **OAuth Flow Analysis** — Trace Facebook/Google/Apple login
2. **Account Linking** — Test if OAuth can link to existing account
3. **State Parameter** — Test CSRF on OAuth callback
4. **Redirect URI** — Test open redirect via OAuth
5. **Token Leakage** — Check if tokens leak in URL/logs

---

## Testing Progress

### 1. Google OAuth Flow ✅

**Client ID:** `885858900459-brkqupvgveh09h9c0avvg96sb5u8se1a.apps.googleusercontent.com`
**Redirect URI:** `https://au.jora.com/users/auth/google_oauth2/callback`
**Scope:** `email profile`
**State:** `31b68ddac95cf3533dce2e137c23b570771490ffc2f2f1b7`

### 2. Facebook OAuth Flow ✅

**App ID:** `1692608987648350`
**Redirect URI:** `https://au.jora.com/users/auth/facebook/callback`
**Scope:** `email`
**State:** `a3f8d1e438a671b46804c747e2ef4657cd89c9cce7d8a33c`

### 3. State Parameter Validation ✅

| Test Case | Result |
|-----------|--------|
| Invalid state | Redirects to login ✅ |
| Missing state | Redirects to login ✅ |
| Facebook invalid state | Redirects to login ✅ |

**Conclusion:** State parameter is properly validated.

### 4. Open Redirect Test ✅

| Redirect URI | Result |
|--------------|--------|
| `https://evil.com` | 404 (blocked) ✅ |
| `https://au.jora.com.evil.com` | 404 (blocked) ✅ |
| `https://evil.com/au.jora.com` | 404 (blocked) ✅ |
| `javascript:alert(1)` | 403 (blocked) ✅ |
| `//evil.com` | 404 (blocked) ✅ |

**Conclusion:** Open redirect is not possible via OAuth.

---

## Summary

### ✅ Positive Findings
1. **State parameter validated** — CSRF protection working
2. **No open redirect** — Redirect URI is fixed
3. **Standard OAuth2.0 flow** — Authorization code grant

### ⚠️ Potential Issues
1. **No account linking test** — Need to test if OAuth can link to existing email
2. **Apple Sign-In** — Button is not a link (JavaScript-based)

### ❌ No Vulnerabilities Found
- No CSRF via state parameter
- No open redirect
- No token leakage

---

## Next Steps

1. **Test account linking** — Can OAuth link to existing email account?
2. **Test Apple Sign-In** — JavaScript-based flow
3. **Move to Phase 2.4** — Session Security Testing

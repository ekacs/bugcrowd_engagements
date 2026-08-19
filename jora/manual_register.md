# Manual Registration Guide — Jora

**Target:** https://au.jora.com/users/sign_up
**Email:** gwansik@bugcrowdninja.com
**Password:** J0raBounty2026!@#

---

## Step-by-Step Registration

### 1. Buka Browser

Buka **Burp Suite Chromium** atau browser biasa, navigate ke:

```
https://au.jora.com/users/sign_up
```

### 2. Isi Form Registrasi

| Field              | Value                       |
| ------------------ | --------------------------- |
| Email address      | `gwansik@bugcrowdninja.com` |
| Password           | `J0raBounty2026!@#`         |
| Terms checkbox     | ✅ Centang (sudah default)   |
| Marketing checkbox | ❌ Uncheck (opsional)        |

### 3. Klik "Create account"

### 4. Onboarding Form (muncul setelah register)

| Field        | Value                                                      |
| ------------ | ---------------------------------------------------------- |
| First name   | `Bug`                                                      |
| Last name    | `Crowd`                                                    |
| Phone number | `412345678` (prefix +61 sudah ada)                         |
| Citizenship  | `Australia`                                                |
| Resume       | Upload file PDF (bebas, bisa dummy) > tidak bisa dilakukan |

**Resume tips:**

- Buka Notepad, tulis:

```
Bug Crowd
Security Researcher
gwansik@bugcrowdninja.com
```

- Save as `resume.txt`
- Buka https://www.ilovepdf.com/txt_to_pdf
- Convert ke PDF, download

### 5. Klik "Continue"x

### 6. Email Verification

- Buka email `gwansik@bugcrowdninja.com`
- Cari email dari Jora
- Klik link verifikasi

### 7. Login

Setelah verifikasi, login ke:

```
https://au.jora.com/users/sign_in
```

- Email: `gwansik@bugcrowdninja.com`
- Password: `J0raBounty2026!@#`

---

## Verification Checklist

Setelah berhasil login, pastikan:

- [x] URL berubah ke `/account` atau `/findjobs`
- [ ] Nama "Bug Crowd" muncul di header > FALSE
- [x] Bisa akses `/account/saved_jobs`
- [ ] Bisa akses `/rpc/job_searches`> FALSE: Whoops! Page not found

---

## Result: Response After Login

```
HTTP/2 302 Found
Date: Wed, 19 Aug 2026 11:09:23 GMT
Content-Type: text/html; charset=utf-8
Location: https://au.jora.com/account
Cf-Ray: a2d8b4aa48c20ad8-SIN
Cf-Cache-Status: DYNAMIC
Cache-Control: no-cache
Server: cloudflare
Set-Cookie: jora_user_sso=nNX3Z1RTMcQAdOW20NAk3dEho1XCqarAfTuIsEIcF48; domain=jora.com; path=/; expires=Wed, 26 Aug 2026 11:09:23 GMT; secure; samesite=lax; HttpOnly
Set-Cookie: jora_user_session_token=eyJfcmFpbHMiOnsibWVzc2FnZSI6Ilcxc3lOakF6TlRNM00xMHNJbk5SVUdKdGMxWmZjRE40TlhOdU1rTk9kSHB0SWl3aU1UYzROekV6TnpjMk15NHhNamd4TlRnaVhRPT0iLCJleHAiOiIyMDI2LTA4LTI2VDExOjA5OjIzLjEyOFoiLCJwdXIiOiJjb29raWUuam9yYV91c2VyX3Nlc3Npb25fdG9rZW4ifX0%3D--07be631b8544bab052d26eb00d824efd33311469; domain=jora.com; path=/; expires=Wed, 26 Aug 2026 11:09:23 GMT; secure; httponly; samesite=lax
Set-Cookie: _jobengine_session=OE5SV1hTUEw3MzBtN28zZ2UyTHNsM1BPbEpRQ2xBMkE0dE9mOGNQMVdaa2VuM1hHcmZNVXVtT0JQTGdDbTQyQzhDYnlveVVLWitFSkNLNnU3cStpZGxjdVZzV2pjVWNManRCVXhkK3BHTGs2RUNuTWJvUFBsQTM0SSs4TEhFL25hUkluUzNWQm9oOG80eTJWR0RBNFhpbDZDcUlVendhVWthZjJreW4ycjVwT1hUMlJTSVhZSHhqc0VzNjQ0SzJEYW01NDFVV1BNcDFqSm9tVTJCRS9nUnpvSm5RNFlTR0xmSjB6d1ArVzQ3T1NkMDQ5QlN3RWpOZVdNa0wyRlpBQnYrWEVaWU5PV1haS0I4cnl3YTk1Wis2d3ZvSGJiWmRwcDZHSkMxWGp0Q0k1S1MxOHJJbzcyOVFrQ1BRSlJCTnMwUXRlQkw2OEtwOFkzYm1ZQzRnZDBVZjVpL3RDRkl4T0crN0NLOGtCU29BLzV4dGZpaTNvcnZKYlBGNkhDeC9JNzdCbE05NjR3MWNpV2xCRnhhNHlqejNqWDQ5anlpQjVvYmZPZHBOWVpERWtyQURUS0UwdXFYYU9OZzlxb1UzUkw4NU1teGQ1NFM5b0lDWlpmYW5vNXJwZFp3dDZ1ZDZ2ZmNyZ254WUV1TTh6OEw0VzN5ekcxYXk2b2Nld2FsODBoejhnTGRwUnZrV3J2TE9JTUF1NzE2NkdDSHEvaWFPak1qL1lqQVFmbldrbkU5aHN4MGs3U1htcXRkVG9UQkJzWWpaL011Q0w2azdhVmRpLzZVeEozT1FTZStrL0xrMnU3a3NTUnEzbDdsaz0tLU0xTHpiSzNvdDgxdEF4VmRtVS80Ync9PQ%3D%3D--c94c9cf7f6b09d73d66cff2b26b63be28ab0d051; domain=jora.com; path=/; secure; httponly; samesite=lax
Strict-Transport-Security: max-age=63072000; includeSubDomains
Referrer-Policy: strict-origin-when-cross-origin
X-Content-Type-Options: nosniff
X-Download-Options: noopen
X-Frame-Options: SAMEORIGIN
X-Permitted-Cross-Domain-Policies: none
X-Xss-Protection: 1; mode=block
Vary: accept-encoding
Server-Timing: cfCacheStatus;desc="DYNAMIC"
Server-Timing: cfEdge;dur=11,cfOrigin;dur=0,cfWorker;dur=281


```

---

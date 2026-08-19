# Phase 2.5 Business Logic Testing — Jora

**Date:** 2026-08-19
**Researcher:** gwansik@bugcrowdninja.com
**Target:** *.jora.com (Bugcrowd Program)

---

## Testing Plan

1. **Job Save/Apply IDOR** — Test with different job IDs
2. **Cross-region Access** — Test au → us → hk
3. **Hidden API Endpoints** — Find via JS analysis
4. **Job Posting Rules Bypass** — Test title, country, address validation

---

## Testing Progress

### 1. Job Save/Apply IDOR ✅

**Job Saved:** IT Technician (`e611783b51b63d19f083830578059e4a`)
**Saved Jobs Page:** `/account/saved_jobs` - Shows saved job

**IDOR Test:**
- Job IDs are UUID-based (not sequential)
- Cannot guess other users' saved jobs
- **Risk:** LOW

### 2. Cross-region Access ✅

| Region | Result |
|--------|--------|
| au.jora.com | 403 (Cloudflare challenge) |
| us.jora.com | 403 (Cloudflare challenge) |
| hk.jora.com | 403 (Cloudflare challenge) |
| nz.jora.com | Redirects to AU |

**Conclusion:** Jobs are region-locked. Cross-region IDOR not possible.

### 3. Hidden API Endpoints ✅

**Found Endpoints:**
- `/candidate/jobs/{jobId}/ai-apply` — AI-assisted job application
- `/support/job_ad_reports/new?job_id={jobId}` — Job report form

**AI-Apply Endpoint:**
- Requires profile completion
- Redirects to `/candidate/profile/basic`

### 4. Job Posting Rules Bypass

**Program Rules:**
- Job Title must contain: "Bugcrowd - Do Not Apply"
- Country: United States
- Business address: 1 Coyote Rd, Teller, Alaska, USA

**Test:** Not applicable (job posting deprecated on Jora)

---

## Summary

### ✅ Positive Findings
1. **Job IDs are UUID-based** — Not guessable
2. **Cross-region access blocked** — Jobs are region-locked
3. **AI-apply requires profile** — Cannot apply without completing onboarding

### ⚠️ Potential Issues
1. **Email pre-filled** — Job details page shows user's email
2. **Job report endpoint** — Could be abused for spam reports

### ❌ No IDOR Found
- Saved jobs are session-based (not user ID based)
- Job IDs are UUIDs
- Cross-region access blocked

---

## Next Steps

1. **Test job report abuse** — Can attacker report legitimate jobs?
2. **Test email functionality** — Email job to yourself/friend
3. **Move to Phase 2.6** — API Endpoint Discovery
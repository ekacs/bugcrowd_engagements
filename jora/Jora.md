# Jora

## Overview

For this program, we're inviting researchers to test Jora's web applications and services - with a focus of identifying security weaknesses that might lead to the compromise of our customer data (mainly, job seekers profiles and resumes).

**IMPORTANT: Please remember to follow the job posting rules outlined in the program brief.**

Thank you for participating!

### Ratings/Rewards:

*For the initial prioritization/rating of findings, this program will use the [Bugcrowd Vulnerability Rating Taxonomy](https://bugcrowd.com/vulnerability-rating-taxonomy). However, it is important to note that a vulnerability priority will be modified due to its likelihood and impact. In any instance where an issue is downgraded, Jora will provide a reasonable justification to the researcher.*

To maximize your reward and payout time frame, please make sure to include the following in your report:

- **An attack scenario**: What is the most likely way an attacker could abuse this vulnerability?
- **Clear reproduction steps**: If we can't easily replicate what you are describing, we may not consider the issue as serious.
- **Recommended fix**: If you have any good ideas on ways to mitigate the risk without impacting normal users, your submission will have more value.

### Triage SLA

For P1/P2 issues, we aim to complete our triage within one business week of the issue being reported. For other issues, it may take us up to three business weeks to triage the issue.

### Targets 1 out of 4

Bugcrowd calculates scope ratings based on the depth and breadth of in-scope targets.

- ## In scope targets

  In scope

  Payment reward chart

  P1

  $1000 – $2500

  P2

  $500 – $1000

  P3

  $100 – $500

  P4

  $50 – $100

  | Name / Location                                                                                                                                            | Tags                                                       | Known issues |
  | ---------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------- | ------------ |
  | `*.jora.com`                                                                                                                                               | - Ruby on Rails<br>- Website Testing<br>- Ruby             |              |
  | `*.jora.xyz`                                                                                                                                               | - API Testing<br>- Website Testing                         |              |
  | `https://apps.apple.com/us/app/jora-jobs-job-search-app/id917565665`<br><br>`https://apps.apple.com/us/app/jora-jobs-job-search-app/id917565665`           | - Objective-C<br>- SwiftUI<br>- Swift<br>- +2              |              |
  | `https://play.google.com/store/apps/details?id=com.jora.android&hl=en_US`<br><br>`https://play.google.com/store/apps/details?id=com.jora.android&hl=en_US` | - Java<br>- Mobile Application Testing<br>- Kotlin<br>- +1 |              |

- ## Out of scope

  Out of scope

  | Name / Location      | Tags              | Known issues |
  | -------------------- | ----------------- | ------------ |
  | `*.joralocal.com.au` | - Website Testing |              |

*Any domain/property of Jora not listed in the targets section is out of scope. This includes any/all subdomains not listed above as well as Jora Local.*

---

### Access

Please sign up for accounts on `https://www.jora.com/` using your @bugcrowdninja.com email address. For more info regarding @bugcrowdninja email addresses, see [here](https://researcherdocs.bugcrowd.com/v2.0/docs/your-bugcrowdninja-email-address).

---

### Rules for posting a job

When posting jobs on Jora only post jobs using the following details:

Job Title (must contain): "Bugcrowd - Do Not Apply"  
Country: United States  
Business address: 1 Coyote Rd, Teller, Alaska, USA  
Email: Your `@bugcrowdninja.com` address

DO NOT post jobs into other regions. Jobs posted within United States will be available on the regional Jora sites.

### Focus areas

We are most interested in critical vulnerabilities that allow access to customer PII data (user's profile's and CV's) or Jora corporate data and access to Jora's internal network. Jora includes regionally branded sites (e.g. https://au.jora.com/ or https://us.jora.com/), these all share the same underlying deployment/code and thus will be treated as one site.

### Rules & Out of Scope

- **DO NOT** interact or affect existing customers during testing. This includes things like posting a job not using the instructions above, which could result in real customers applying for your test job ads!!
- Automated vulnerability scanning tools are strictly prohibited.
- Jora regularly blocks attacks from users performing suspicious activity. All email addresses belonging to researchers should be your @bugcrowdninja.com.

### Exclusions

- Cookie flags, i.e. Secure and HTTPOnly.
- Volume related issues, i.e. brute-force, rate-limiting, and denial of service.
- Email configuration, i.e. SPF, DKIM, and DMARC.
- Error pages, i.e. verbose error messages, stack traces, and invalid status codes.
- Admin or maintenance pages, i.e. monitoring system login pages, and pages with no sensitive information.
- Clickjacking, i.e. missing X-Frame-Options header.
- Pre-Authentication Account Takeover.
- CSRF on unauthenticated resources, i.e. login/logout, pages with anonymous access, and non-sensitive information.
- Mobile issues that require root access, i.e. credentials in Android SharedPreferences.
- Non-sensitive exposed API keys, i.e. Google Maps and Raygun.
- Absent or misconfigured HTTP headers, i.e. Content-Security-Policy, Strict-Transport-Security, X-XSS-Protection and Cache-Control.
- Configuration that is not directly exploitable, i.e. weak TLS ciphers, password policy, session expiration, and certificate pinning.
- Vulnerabilities exclusive to outdated, unpatched and unsupported browsers, mobile applications and mobile operating systems.

### What’s new

[View all announcements](https://bugcrowd.com/engagements/jora/announcements)

- ![twu’s avatar](https://crowdicons.bugcrowdusercontent.com/c/098efa245b264732a32beeb73965104e.png)

  twu announced Pre-authentication account takeover findings are now out of scope

  - over 3 years ago(03 Apr 2023 06:51:59 GMT+7)

  Effective immediately, pre-authentication account takeover findings are now out of scope. Please re-review the bounty brief in detail and adjust your testing, and all scanners accordingly to make sure you are only testing and submitting in-scope bugs.

  Any pending submissions submitted before the out of scope changes will be reviewed and processed accordingly.

  If you have any questions on the change in the scope, please reach out to [support@bugcrowd.com](mailto:support@bugcrowd.com).

- ![Bugcrowd-JF’s avatar](https://crowdicons.bugcrowdusercontent.com/c/cbd718aaf4c6403fba890d9d3f67fb2a.png)![Bugcrowd logo](https://bugcrowd.com/assets/researcher-engagement-brief/bugcrowd-b-square-CQUEZ2FD.digested.svg)

  Bugcrowd-JF announced Updates to the scope!

  - over 5 years ago(19 Mar 2021 07:28:43 GMT+7)

  We have exciting news for Jora!

  There have been changes with the job posting rules (updated Country and Business address) and the addition of a new target (*.jora.xyz).

  **Job posting rules:**  
  Job Title (must contain): "Bugcrowd - Do Not Apply"  
  Country: United States  
  Business address: 1 Coyote Rd, Teller, Alaska, USA  
  Email: Your `@bugcrowdninja.com` address

  As always, please be sure to review the program brief in detail, and if you have any questions, please reach out [support@bugcrowd.com](mailto:support@bugcrowd.com).

  Happy Hunting!

- ![Jeff’s avatar](https://crowdicons.bugcrowdusercontent.com/c/9afead6565e94c22bbbaa6a37d0d315a.png)

  Jeff announced Updated Jora job posting rules

  - over 6 years ago(18 Nov 2019 16:06:06 GMT+7)

  Hi everyone,

  The rules for posting a test job on Jora have changed. In order for test jobs to be published, please use `Attapu, Attapeu Province` in the Job City field instead of `Pakxan`.

  For full details of the job posting rules, please see the program brief.

  Happy Hunting!

  Jora Team

### Recent activity

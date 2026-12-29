# [On-Call Handoff] SSSD Domain Profile: acct (sssd)

Previous on-call escalated **SSSD Domain Profile: acct (sssd)** (`IA125`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/sssd/conf.d/acct.conf`
- **Goal:** Ensure **`[domain/acct.internal]`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/sssd/conf.d/acct.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

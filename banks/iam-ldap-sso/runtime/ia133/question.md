# [On-Call Handoff] SSSD Domain Profile: bak (sssd)

Previous on-call escalated **SSSD Domain Profile: bak (sssd)** (`IA133`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/sssd/conf.d/bak.conf`
- **Goal:** Ensure **`[domain/bak.internal]`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/sssd/conf.d/bak.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

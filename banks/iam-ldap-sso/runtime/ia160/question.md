# [On-Call Handoff] SSSD Domain Profile: file (sssd)

Previous on-call escalated **SSSD Domain Profile: file (sssd)** (`IA160`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/sssd/conf.d/file.conf`
- **Goal:** Ensure **`[domain/file.internal]`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/sssd/conf.d/file.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

# [On-Call Handoff] SSSD Domain Profile: batch (sssd)

Previous on-call escalated **SSSD Domain Profile: batch (sssd)** (`IA134`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/sssd/conf.d/batch.conf`
- **Goal:** Ensure **`[domain/batch.internal]`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/sssd/conf.d/batch.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

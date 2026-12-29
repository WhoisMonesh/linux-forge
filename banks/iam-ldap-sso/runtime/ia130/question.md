# [On-Call Handoff] SSSD Domain Profile: arch (sssd)

Previous on-call escalated **SSSD Domain Profile: arch (sssd)** (`IA130`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/sssd/conf.d/arch.conf`
- **Goal:** Ensure **`[domain/arch.internal]`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/sssd/conf.d/arch.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

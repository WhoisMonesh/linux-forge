# [On-Call Handoff] PAM Policy Drop-In: api (pam)

Previous on-call escalated **PAM Policy Drop-In: api (pam)** (`IA252`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/pam.d/custom-api`
- **Goal:** Ensure **`service: api`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/pam.d/custom-api` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

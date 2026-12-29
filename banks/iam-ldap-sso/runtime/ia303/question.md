# [On-Call Handoff] PAM Policy Drop-In: job (pam)

Previous on-call escalated **PAM Policy Drop-In: job (pam)** (`IA303`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/pam.d/custom-job`
- **Goal:** Ensure **`service: job`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/pam.d/custom-job` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

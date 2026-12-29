# [On-Call Handoff] PAM Policy Drop-In: evt (pam)

Previous on-call escalated **PAM Policy Drop-In: evt (pam)** (`IA281`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/pam.d/custom-evt`
- **Goal:** Ensure **`service: evt`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/pam.d/custom-evt` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

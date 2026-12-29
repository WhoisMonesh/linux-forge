# [On-Call Handoff] PAM Policy Drop-In: ci (pam)

Previous on-call escalated **PAM Policy Drop-In: ci (pam)** (`IA269`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/pam.d/custom-ci`
- **Goal:** Ensure **`service: ci`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/pam.d/custom-ci` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

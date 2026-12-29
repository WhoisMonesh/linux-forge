# [On-Call Handoff] PAM Policy Drop-In: data (pam)

Previous on-call escalated **PAM Policy Drop-In: data (pam)** (`IA275`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/pam.d/custom-data`
- **Goal:** Ensure **`service: data`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/pam.d/custom-data` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

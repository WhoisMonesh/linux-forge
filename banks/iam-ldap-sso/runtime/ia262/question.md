# [On-Call Handoff] PAM Policy Drop-In: bus (pam)

Previous on-call escalated **PAM Policy Drop-In: bus (pam)** (`IA262`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/pam.d/custom-bus`
- **Goal:** Ensure **`service: bus`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/pam.d/custom-bus` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

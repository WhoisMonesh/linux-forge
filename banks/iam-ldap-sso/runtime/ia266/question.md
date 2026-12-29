# [On-Call Handoff] PAM Policy Drop-In: cdn (pam)

Previous on-call escalated **PAM Policy Drop-In: cdn (pam)** (`IA266`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/pam.d/custom-cdn`
- **Goal:** Ensure **`service: cdn`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/pam.d/custom-cdn` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

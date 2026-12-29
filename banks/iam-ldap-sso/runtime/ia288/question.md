# [On-Call Handoff] PAM Policy Drop-In: form (pam)

Previous on-call escalated **PAM Policy Drop-In: form (pam)** (`IA288`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/pam.d/custom-form`
- **Goal:** Ensure **`service: form`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/pam.d/custom-form` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

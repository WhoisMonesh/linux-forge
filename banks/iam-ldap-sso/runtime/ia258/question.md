# [On-Call Handoff] PAM Policy Drop-In: batch (pam)

Previous on-call escalated **PAM Policy Drop-In: batch (pam)** (`IA258`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/pam.d/custom-batch`
- **Goal:** Ensure **`service: batch`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/pam.d/custom-batch` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

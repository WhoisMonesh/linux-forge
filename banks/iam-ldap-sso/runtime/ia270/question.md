# [On-Call Handoff] PAM Policy Drop-In: cli (pam)

Previous on-call escalated **PAM Policy Drop-In: cli (pam)** (`IA270`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/pam.d/custom-cli`
- **Goal:** Ensure **`service: cli`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/pam.d/custom-cli` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

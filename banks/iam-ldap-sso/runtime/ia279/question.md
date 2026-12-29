# [On-Call Handoff] PAM Policy Drop-In: edge (pam)

Previous on-call escalated **PAM Policy Drop-In: edge (pam)** (`IA279`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/pam.d/custom-edge`
- **Goal:** Ensure **`service: edge`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/pam.d/custom-edge` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

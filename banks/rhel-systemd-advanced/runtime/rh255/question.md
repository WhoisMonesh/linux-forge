# [On-Call Handoff] udev Device Rule: auth (udev)

Previous on-call escalated **udev Device Rule: auth (udev)** (`RH255`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/udev/rules.d/99-auth.rules`
- **Goal:** Ensure **`ID_SERIAL}=="auth"`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/udev/rules.d/99-auth.rules` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

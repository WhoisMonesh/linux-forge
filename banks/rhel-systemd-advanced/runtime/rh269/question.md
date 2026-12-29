# [On-Call Handoff] udev Device Rule: ci (udev)

Previous on-call escalated **udev Device Rule: ci (udev)** (`RH269`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/udev/rules.d/99-ci.rules`
- **Goal:** Ensure **`ID_SERIAL}=="ci"`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/udev/rules.d/99-ci.rules` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

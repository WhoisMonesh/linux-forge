# [On-Call Handoff] udev Device Rule: file (udev)

Previous on-call escalated **udev Device Rule: file (udev)** (`RH284`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/udev/rules.d/99-file.rules`
- **Goal:** Ensure **`ID_SERIAL}=="file"`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/udev/rules.d/99-file.rules` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

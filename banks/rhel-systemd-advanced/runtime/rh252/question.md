# [On-Call Handoff] udev Device Rule: api (udev)

Previous on-call escalated **udev Device Rule: api (udev)** (`RH252`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/udev/rules.d/99-api.rules`
- **Goal:** Ensure **`ID_SERIAL}=="api"`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/udev/rules.d/99-api.rules` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

# [On-Call Handoff] udev Device Rule: gw (udev)

Previous on-call escalated **udev Device Rule: gw (udev)** (`RH294`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/udev/rules.d/99-gw.rules`
- **Goal:** Ensure **`ID_SERIAL}=="gw"`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/udev/rules.d/99-gw.rules` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

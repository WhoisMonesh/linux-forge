# [On-Call Handoff] udev Device Rule: geo (udev)

Previous on-call escalated **udev Device Rule: geo (udev)** (`RH290`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/udev/rules.d/99-geo.rules`
- **Goal:** Ensure **`ID_SERIAL}=="geo"`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/udev/rules.d/99-geo.rules` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

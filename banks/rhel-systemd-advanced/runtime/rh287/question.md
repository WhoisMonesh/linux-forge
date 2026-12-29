# [On-Call Handoff] udev Device Rule: flow (udev)

Previous on-call escalated **udev Device Rule: flow (udev)** (`RH287`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/udev/rules.d/99-flow.rules`
- **Goal:** Ensure **`ID_SERIAL}=="flow"`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/udev/rules.d/99-flow.rules` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

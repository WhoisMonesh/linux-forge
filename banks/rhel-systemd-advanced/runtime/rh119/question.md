# [On-Call Handoff] Systemd .path Unit: kiosk (path)

Previous on-call escalated **Systemd .path Unit: kiosk (path)** (`RH119`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/systemd/system/watch-kiosk.path`
- **Goal:** Ensure **`PathChanged=/opt/watch/kiosk`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/systemd/system/watch-kiosk.path` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

# [On-Call Handoff] Systemd .path Unit: evt (path)

Previous on-call escalated **Systemd .path Unit: evt (path)** (`RH095`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/systemd/system/watch-evt.path`
- **Goal:** Ensure **`PathChanged=/opt/watch/evt`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/systemd/system/watch-evt.path` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

# [On-Call Handoff] Systemd .path Unit: auth (path)

Previous on-call escalated **Systemd .path Unit: auth (path)** (`RH069`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/systemd/system/watch-auth.path`
- **Goal:** Ensure **`PathChanged=/opt/watch/auth`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/systemd/system/watch-auth.path` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

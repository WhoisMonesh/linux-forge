# [On-Call Handoff] Systemd .path Unit: mail (path)

Previous on-call escalated **Systemd .path Unit: mail (path)** (`RH121`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/systemd/system/watch-mail.path`
- **Goal:** Ensure **`PathChanged=/opt/watch/mail`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/systemd/system/watch-mail.path` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

# [On-Call Handoff] Systemd .path Unit: cert (path)

Previous on-call escalated **Systemd .path Unit: cert (path)** (`RH081`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/systemd/system/watch-cert.path`
- **Goal:** Ensure **`PathChanged=/opt/watch/cert`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/systemd/system/watch-cert.path` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

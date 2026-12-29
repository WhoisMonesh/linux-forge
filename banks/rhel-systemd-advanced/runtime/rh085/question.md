# [On-Call Handoff] Systemd .path Unit: cms (path)

Previous on-call escalated **Systemd .path Unit: cms (path)** (`RH085`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/systemd/system/watch-cms.path`
- **Goal:** Ensure **`PathChanged=/opt/watch/cms`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/systemd/system/watch-cms.path` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

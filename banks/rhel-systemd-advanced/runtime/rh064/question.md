# [On-Call Handoff] Systemd .path Unit: adm (path)

Previous on-call escalated **Systemd .path Unit: adm (path)** (`RH064`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/systemd/system/watch-adm.path`
- **Goal:** Ensure **`PathChanged=/opt/watch/adm`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/systemd/system/watch-adm.path` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

# [On-Call Handoff] Systemd .path Unit: map (path)

Previous on-call escalated **Systemd .path Unit: map (path)** (`RH122`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/systemd/system/watch-map.path`
- **Goal:** Ensure **`PathChanged=/opt/watch/map`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/systemd/system/watch-map.path` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

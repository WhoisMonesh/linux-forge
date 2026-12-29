# [On-Call Handoff] Systemd .path Unit: cache (path)

Previous on-call escalated **Systemd .path Unit: cache (path)** (`RH077`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/systemd/system/watch-cache.path`
- **Goal:** Ensure **`PathChanged=/opt/watch/cache`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/systemd/system/watch-cache.path` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

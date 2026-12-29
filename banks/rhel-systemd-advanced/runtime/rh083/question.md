# [On-Call Handoff] Systemd .path Unit: ci (path)

Previous on-call escalated **Systemd .path Unit: ci (path)** (`RH083`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/systemd/system/watch-ci.path`
- **Goal:** Ensure **`PathChanged=/opt/watch/ci`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/systemd/system/watch-ci.path` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

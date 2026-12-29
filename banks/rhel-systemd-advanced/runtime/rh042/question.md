# [On-Call Handoff] Systemd .socket Unit: geo (socket)

Previous on-call escalated **Systemd .socket Unit: geo (socket)** (`RH042`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/systemd/system/sock-geo.socket`
- **Goal:** Ensure **`ListenStream=9441`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/systemd/system/sock-geo.socket` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

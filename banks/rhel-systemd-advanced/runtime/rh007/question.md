# [On-Call Handoff] Systemd .socket Unit: auth (socket)

Previous on-call escalated **Systemd .socket Unit: auth (socket)** (`RH007`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/systemd/system/sock-auth.socket`
- **Goal:** Ensure **`ListenStream=9406`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/systemd/system/sock-auth.socket` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

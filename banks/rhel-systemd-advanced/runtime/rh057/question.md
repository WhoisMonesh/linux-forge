# [On-Call Handoff] Systemd .socket Unit: kiosk (socket)

Previous on-call escalated **Systemd .socket Unit: kiosk (socket)** (`RH057`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/systemd/system/sock-kiosk.socket`
- **Goal:** Ensure **`ListenStream=9456`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/systemd/system/sock-kiosk.socket` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

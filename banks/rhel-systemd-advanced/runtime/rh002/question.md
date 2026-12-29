# [On-Call Handoff] Systemd .socket Unit: adm (socket)

Previous on-call escalated **Systemd .socket Unit: adm (socket)** (`RH002`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/systemd/system/sock-adm.socket`
- **Goal:** Ensure **`ListenStream=9401`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/systemd/system/sock-adm.socket` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

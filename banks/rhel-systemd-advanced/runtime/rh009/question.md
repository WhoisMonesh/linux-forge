# [On-Call Handoff] Systemd .socket Unit: bak (socket)

Previous on-call escalated **Systemd .socket Unit: bak (socket)** (`RH009`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/systemd/system/sock-bak.socket`
- **Goal:** Ensure **`ListenStream=9408`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/systemd/system/sock-bak.socket` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

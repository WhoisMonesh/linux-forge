# [On-Call Handoff] Systemd .socket Unit: arch (socket)

Previous on-call escalated **Systemd .socket Unit: arch (socket)** (`RH006`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/systemd/system/sock-arch.socket`
- **Goal:** Ensure **`ListenStream=9405`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/systemd/system/sock-arch.socket` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

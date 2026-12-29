# [On-Call Handoff] Systemd .socket Unit: flow (socket)

Previous on-call escalated **Systemd .socket Unit: flow (socket)** (`RH039`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/systemd/system/sock-flow.socket`
- **Goal:** Ensure **`ListenStream=9438`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/systemd/system/sock-flow.socket` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

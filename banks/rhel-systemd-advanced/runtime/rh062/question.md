# [On-Call Handoff] Systemd .socket Unit: meta (socket)

Previous on-call escalated **Systemd .socket Unit: meta (socket)** (`RH062`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/systemd/system/sock-meta.socket`
- **Goal:** Ensure **`ListenStream=9461`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/systemd/system/sock-meta.socket` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

# [On-Call Handoff] Systemd .socket Unit: exp (socket)

Previous on-call escalated **Systemd .socket Unit: exp (socket)** (`RH034`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/systemd/system/sock-exp.socket`
- **Goal:** Ensure **`ListenStream=9433`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/systemd/system/sock-exp.socket` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

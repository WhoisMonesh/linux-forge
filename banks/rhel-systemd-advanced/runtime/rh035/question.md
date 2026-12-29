# [On-Call Handoff] Systemd .socket Unit: fed (socket)

Previous on-call escalated **Systemd .socket Unit: fed (socket)** (`RH035`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/systemd/system/sock-fed.socket`
- **Goal:** Ensure **`ListenStream=9434`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/systemd/system/sock-fed.socket` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

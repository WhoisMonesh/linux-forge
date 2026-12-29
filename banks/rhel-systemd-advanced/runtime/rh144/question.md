# [On-Call Handoff] Systemd .slice Cgroup: chat (slice)

Previous on-call escalated **Systemd .slice Cgroup: chat (slice)** (`RH144`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/systemd/system/app-chat.slice`
- **Goal:** Ensure **`Description=Slice chat`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/systemd/system/app-chat.slice` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

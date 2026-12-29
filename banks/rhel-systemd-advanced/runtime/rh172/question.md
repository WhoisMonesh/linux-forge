# [On-Call Handoff] Systemd .slice Cgroup: hook (slice)

Previous on-call escalated **Systemd .slice Cgroup: hook (slice)** (`RH172`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/systemd/system/app-hook.slice`
- **Goal:** Ensure **`Description=Slice hook`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/systemd/system/app-hook.slice` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

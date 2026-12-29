# [On-Call Handoff] Systemd .slice Cgroup: flag (slice)

Previous on-call escalated **Systemd .slice Cgroup: flag (slice)** (`RH162`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/systemd/system/app-flag.slice`
- **Goal:** Ensure **`Description=Slice flag`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/systemd/system/app-flag.slice` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

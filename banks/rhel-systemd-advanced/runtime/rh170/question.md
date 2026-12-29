# [On-Call Handoff] Systemd .slice Cgroup: gw (slice)

Previous on-call escalated **Systemd .slice Cgroup: gw (slice)** (`RH170`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/systemd/system/app-gw.slice`
- **Goal:** Ensure **`Description=Slice gw`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/systemd/system/app-gw.slice` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

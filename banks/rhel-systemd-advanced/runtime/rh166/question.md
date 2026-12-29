# [On-Call Handoff] Systemd .slice Cgroup: geo (slice)

Previous on-call escalated **Systemd .slice Cgroup: geo (slice)** (`RH166`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/systemd/system/app-geo.slice`
- **Goal:** Ensure **`Description=Slice geo`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/systemd/system/app-geo.slice` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

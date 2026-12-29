# [On-Call Handoff] Systemd .slice Cgroup: edge (slice)

Previous on-call escalated **Systemd .slice Cgroup: edge (slice)** (`RH155`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/systemd/system/app-edge.slice`
- **Goal:** Ensure **`Description=Slice edge`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/systemd/system/app-edge.slice` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

# [On-Call Handoff] Systemd .slice Cgroup: cert (slice)

Previous on-call escalated **Systemd .slice Cgroup: cert (slice)** (`RH143`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/systemd/system/app-cert.slice`
- **Goal:** Ensure **`Description=Slice cert`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/systemd/system/app-cert.slice` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

# [On-Call Handoff] Systemd .slice Cgroup: kiosk (slice)

Previous on-call escalated **Systemd .slice Cgroup: kiosk (slice)** (`RH181`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/systemd/system/app-kiosk.slice`
- **Goal:** Ensure **`Description=Slice kiosk`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/systemd/system/app-kiosk.slice` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

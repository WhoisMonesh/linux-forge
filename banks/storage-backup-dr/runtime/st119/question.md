# [On-Call Handoff] mdadm RAID Array Config: kiosk (mdadm)

Previous on-call escalated **mdadm RAID Array Config: kiosk (mdadm)** (`ST119`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/mdadm/conf.d/kiosk.conf`
- **Goal:** Ensure **`/dev/md/kiosk`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/mdadm/conf.d/kiosk.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

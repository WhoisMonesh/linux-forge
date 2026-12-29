# [On-Call Handoff] mdadm RAID Array Config: alert (mdadm)

Previous on-call escalated **mdadm RAID Array Config: alert (mdadm)** (`ST065`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/mdadm/conf.d/alert.conf`
- **Goal:** Ensure **`/dev/md/alert`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/mdadm/conf.d/alert.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

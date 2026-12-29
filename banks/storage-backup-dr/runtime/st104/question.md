# [On-Call Handoff] mdadm RAID Array Config: geo (mdadm)

Previous on-call escalated **mdadm RAID Array Config: geo (mdadm)** (`ST104`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/mdadm/conf.d/geo.conf`
- **Goal:** Ensure **`/dev/md/geo`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/mdadm/conf.d/geo.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

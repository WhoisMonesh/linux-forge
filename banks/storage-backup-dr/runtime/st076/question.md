# [On-Call Handoff] mdadm RAID Array Config: bus (mdadm)

Previous on-call escalated **mdadm RAID Array Config: bus (mdadm)** (`ST076`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/mdadm/conf.d/bus.conf`
- **Goal:** Ensure **`/dev/md/bus`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/mdadm/conf.d/bus.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

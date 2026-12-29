# [On-Call Handoff] mdadm RAID Array Config: ing (mdadm)

Previous on-call escalated **mdadm RAID Array Config: ing (mdadm)** (`ST115`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/mdadm/conf.d/ing.conf`
- **Goal:** Ensure **`/dev/md/ing`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/mdadm/conf.d/ing.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

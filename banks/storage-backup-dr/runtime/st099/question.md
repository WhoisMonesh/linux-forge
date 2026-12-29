# [On-Call Handoff] mdadm RAID Array Config: fin (mdadm)

Previous on-call escalated **mdadm RAID Array Config: fin (mdadm)** (`ST099`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/mdadm/conf.d/fin.conf`
- **Goal:** Ensure **`/dev/md/fin`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/mdadm/conf.d/fin.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

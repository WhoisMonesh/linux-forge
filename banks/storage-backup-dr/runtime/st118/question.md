# [On-Call Handoff] mdadm RAID Array Config: key (mdadm)

Previous on-call escalated **mdadm RAID Array Config: key (mdadm)** (`ST118`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/mdadm/conf.d/key.conf`
- **Goal:** Ensure **`/dev/md/key`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/mdadm/conf.d/key.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

# [On-Call Handoff] mdadm RAID Array Config: file (mdadm)

Previous on-call escalated **mdadm RAID Array Config: file (mdadm)** (`ST098`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/mdadm/conf.d/file.conf`
- **Goal:** Ensure **`/dev/md/file`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/mdadm/conf.d/file.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

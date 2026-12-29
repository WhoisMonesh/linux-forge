# [On-Call Handoff] mdadm RAID Array Config: meta (mdadm)

Previous on-call escalated **mdadm RAID Array Config: meta (mdadm)** (`ST124`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/mdadm/conf.d/meta.conf`
- **Goal:** Ensure **`/dev/md/meta`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/mdadm/conf.d/meta.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

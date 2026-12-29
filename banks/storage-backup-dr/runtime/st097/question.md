# [On-Call Handoff] mdadm RAID Array Config: fed (mdadm)

Previous on-call escalated **mdadm RAID Array Config: fed (mdadm)** (`ST097`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/mdadm/conf.d/fed.conf`
- **Goal:** Ensure **`/dev/md/fed`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/mdadm/conf.d/fed.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

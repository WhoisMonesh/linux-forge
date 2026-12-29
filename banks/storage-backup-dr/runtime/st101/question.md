# [On-Call Handoff] mdadm RAID Array Config: flow (mdadm)

Previous on-call escalated **mdadm RAID Array Config: flow (mdadm)** (`ST101`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/mdadm/conf.d/flow.conf`
- **Goal:** Ensure **`/dev/md/flow`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/mdadm/conf.d/flow.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

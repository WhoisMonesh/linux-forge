# [On-Call Handoff] ZFS Dataset Policy: etl (zfs)

Previous on-call escalated **ZFS Dataset Policy: etl (zfs)** (`ST032`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/zfs/conf.d/etl.conf`
- **Goal:** Ensure **`tank/etl`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/zfs/conf.d/etl.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

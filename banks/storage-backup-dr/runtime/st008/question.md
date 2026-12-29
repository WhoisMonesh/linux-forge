# [On-Call Handoff] ZFS Dataset Policy: auto (zfs)

Previous on-call escalated **ZFS Dataset Policy: auto (zfs)** (`ST008`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/zfs/conf.d/auto.conf`
- **Goal:** Ensure **`tank/auto`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/zfs/conf.d/auto.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

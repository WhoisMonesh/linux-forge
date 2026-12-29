# [On-Call Handoff] ZFS Dataset Policy: fin (zfs)

Previous on-call escalated **ZFS Dataset Policy: fin (zfs)** (`ST037`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/zfs/conf.d/fin.conf`
- **Goal:** Ensure **`tank/fin`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/zfs/conf.d/fin.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

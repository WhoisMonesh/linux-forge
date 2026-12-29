# [On-Call Handoff] ZFS Dataset Policy: file (zfs)

Previous on-call escalated **ZFS Dataset Policy: file (zfs)** (`ST036`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/zfs/conf.d/file.conf`
- **Goal:** Ensure **`tank/file`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/zfs/conf.d/file.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

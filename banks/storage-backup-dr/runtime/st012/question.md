# [On-Call Handoff] ZFS Dataset Policy: blob (zfs)

Previous on-call escalated **ZFS Dataset Policy: blob (zfs)** (`ST012`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/zfs/conf.d/blob.conf`
- **Goal:** Ensure **`tank/blob`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/zfs/conf.d/blob.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

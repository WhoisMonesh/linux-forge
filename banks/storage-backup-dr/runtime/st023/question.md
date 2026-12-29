# [On-Call Handoff] ZFS Dataset Policy: cms (zfs)

Previous on-call escalated **ZFS Dataset Policy: cms (zfs)** (`ST023`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/zfs/conf.d/cms.conf`
- **Goal:** Ensure **`tank/cms`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/zfs/conf.d/cms.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

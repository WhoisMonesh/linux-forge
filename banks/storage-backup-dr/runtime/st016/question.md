# [On-Call Handoff] ZFS Dataset Policy: calc (zfs)

Previous on-call escalated **ZFS Dataset Policy: calc (zfs)** (`ST016`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/zfs/conf.d/calc.conf`
- **Goal:** Ensure **`tank/calc`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/zfs/conf.d/calc.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

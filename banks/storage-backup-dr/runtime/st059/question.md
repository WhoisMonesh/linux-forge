# [On-Call Handoff] ZFS Dataset Policy: mail (zfs)

Previous on-call escalated **ZFS Dataset Policy: mail (zfs)** (`ST059`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/zfs/conf.d/mail.conf`
- **Goal:** Ensure **`tank/mail`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/zfs/conf.d/mail.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

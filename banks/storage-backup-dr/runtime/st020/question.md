# [On-Call Handoff] ZFS Dataset Policy: chat (zfs)

Previous on-call escalated **ZFS Dataset Policy: chat (zfs)** (`ST020`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/zfs/conf.d/chat.conf`
- **Goal:** Ensure **`tank/chat`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/zfs/conf.d/chat.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

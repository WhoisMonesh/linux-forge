# [On-Call Handoff] mdadm RAID Array Config: chat (mdadm)

Previous on-call escalated **mdadm RAID Array Config: chat (mdadm)** (`ST082`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/mdadm/conf.d/chat.conf`
- **Goal:** Ensure **`/dev/md/chat`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/mdadm/conf.d/chat.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

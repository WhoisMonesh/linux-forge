# [On-Call Handoff] Samba Share Block: auto (smb)

Previous on-call escalated **Samba Share Block: auto (smb)** (`ST194`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/samba/conf.d/auto.conf`
- **Goal:** Ensure **`path = /srv/smb/auto`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/samba/conf.d/auto.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

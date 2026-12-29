# [On-Call Handoff] Samba Share Block: hr (smb)

Previous on-call escalated **Samba Share Block: hr (smb)** (`ST235`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/samba/conf.d/hr.conf`
- **Goal:** Ensure **`path = /srv/smb/hr`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/samba/conf.d/hr.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

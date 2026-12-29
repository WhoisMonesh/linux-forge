# [On-Call Handoff] Samba Share Block: fw (smb)

Previous on-call escalated **Samba Share Block: fw (smb)** (`ST227`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/samba/conf.d/fw.conf`
- **Goal:** Ensure **`path = /srv/smb/fw`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/samba/conf.d/fw.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

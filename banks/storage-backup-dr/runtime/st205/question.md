# [On-Call Handoff] Samba Share Block: cert (smb)

Previous on-call escalated **Samba Share Block: cert (smb)** (`ST205`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/samba/conf.d/cert.conf`
- **Goal:** Ensure **`path = /srv/smb/cert`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/samba/conf.d/cert.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

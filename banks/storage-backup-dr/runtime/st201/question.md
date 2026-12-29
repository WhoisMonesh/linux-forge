# [On-Call Handoff] Samba Share Block: cache (smb)

Previous on-call escalated **Samba Share Block: cache (smb)** (`ST201`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/samba/conf.d/cache.conf`
- **Goal:** Ensure **`path = /srv/smb/cache`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/samba/conf.d/cache.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

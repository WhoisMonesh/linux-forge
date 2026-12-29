# [On-Call Handoff] Samba Share Block: acct (smb)

Previous on-call escalated **Samba Share Block: acct (smb)** (`ST187`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/samba/conf.d/acct.conf`
- **Goal:** Ensure **`path = /srv/smb/acct`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/samba/conf.d/acct.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

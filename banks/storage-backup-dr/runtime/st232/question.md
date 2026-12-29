# [On-Call Handoff] Samba Share Block: gw (smb)

Previous on-call escalated **Samba Share Block: gw (smb)** (`ST232`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/samba/conf.d/gw.conf`
- **Goal:** Ensure **`path = /srv/smb/gw`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/samba/conf.d/gw.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

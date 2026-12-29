# [On-Call Handoff] Samba Share Block: chat (smb)

Previous on-call escalated **Samba Share Block: chat (smb)** (`ST206`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/samba/conf.d/chat.conf`
- **Goal:** Ensure **`path = /srv/smb/chat`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/samba/conf.d/chat.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

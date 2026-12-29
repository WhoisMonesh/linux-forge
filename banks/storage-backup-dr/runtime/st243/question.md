# [On-Call Handoff] Samba Share Block: kiosk (smb)

Previous on-call escalated **Samba Share Block: kiosk (smb)** (`ST243`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/samba/conf.d/kiosk.conf`
- **Goal:** Ensure **`path = /srv/smb/kiosk`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/samba/conf.d/kiosk.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

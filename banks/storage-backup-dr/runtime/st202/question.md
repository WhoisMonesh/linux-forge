# [On-Call Handoff] Samba Share Block: calc (smb)

Previous on-call escalated **Samba Share Block: calc (smb)** (`ST202`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/samba/conf.d/calc.conf`
- **Goal:** Ensure **`path = /srv/smb/calc`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/samba/conf.d/calc.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

# [On-Call Handoff] Samba Share Block: gql (smb)

Previous on-call escalated **Samba Share Block: gql (smb)** (`ST230`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/samba/conf.d/gql.conf`
- **Goal:** Ensure **`path = /srv/smb/gql`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/samba/conf.d/gql.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

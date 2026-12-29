# [Staging Promotion Blocker] Samba Share Block: arch (smb)

Release automation paused promotion for **Samba Share Block: arch (smb)** (`ST192`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/samba/conf.d/arch.conf`
- **Validation check:** Expects **`path = /srv/smb/arch`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/samba/conf.d/arch.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.

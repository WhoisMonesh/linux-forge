# [Staging Promotion Blocker] Samba Share Block: inv (smb)

Release automation paused promotion for **Samba Share Block: inv (smb)** (`ST240`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/samba/conf.d/inv.conf`
- **Validation check:** Expects **`path = /srv/smb/inv`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/samba/conf.d/inv.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.

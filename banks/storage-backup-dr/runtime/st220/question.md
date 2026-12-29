# [Staging Promotion Blocker] Samba Share Block: exp (smb)

Release automation paused promotion for **Samba Share Block: exp (smb)** (`ST220`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/samba/conf.d/exp.conf`
- **Validation check:** Expects **`path = /srv/smb/exp`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/samba/conf.d/exp.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.

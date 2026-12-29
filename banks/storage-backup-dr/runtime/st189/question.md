# [Staging Promotion Blocker] Samba Share Block: alert (smb)

Release automation paused promotion for **Samba Share Block: alert (smb)** (`ST189`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/samba/conf.d/alert.conf`
- **Validation check:** Expects **`path = /srv/smb/alert`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/samba/conf.d/alert.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.

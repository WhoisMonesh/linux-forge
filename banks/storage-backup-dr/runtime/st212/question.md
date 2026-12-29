# [Staging Promotion Blocker] Samba Share Block: cron (smb)

Release automation paused promotion for **Samba Share Block: cron (smb)** (`ST212`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/samba/conf.d/cron.conf`
- **Validation check:** Expects **`path = /srv/smb/cron`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/samba/conf.d/cron.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.

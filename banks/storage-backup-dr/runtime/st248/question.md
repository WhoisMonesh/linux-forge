# [Staging Promotion Blocker] Samba Share Block: meta (smb)

Release automation paused promotion for **Samba Share Block: meta (smb)** (`ST248`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/samba/conf.d/meta.conf`
- **Validation check:** Expects **`path = /srv/smb/meta`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/samba/conf.d/meta.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.

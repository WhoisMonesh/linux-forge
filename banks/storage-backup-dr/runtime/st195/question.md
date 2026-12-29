# [Staging Promotion Blocker] Samba Share Block: bak (smb)

Release automation paused promotion for **Samba Share Block: bak (smb)** (`ST195`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/samba/conf.d/bak.conf`
- **Validation check:** Expects **`path = /srv/smb/bak`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/samba/conf.d/bak.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.

# [Staging Promotion Blocker] Samba Share Block: map (smb)

Release automation paused promotion for **Samba Share Block: map (smb)** (`ST246`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/samba/conf.d/map.conf`
- **Validation check:** Expects **`path = /srv/smb/map`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/samba/conf.d/map.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.

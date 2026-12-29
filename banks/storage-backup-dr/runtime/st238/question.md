# [Staging Promotion Blocker] Samba Share Block: img (smb)

Release automation paused promotion for **Samba Share Block: img (smb)** (`ST238`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/samba/conf.d/img.conf`
- **Validation check:** Expects **`path = /srv/smb/img`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/samba/conf.d/img.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.

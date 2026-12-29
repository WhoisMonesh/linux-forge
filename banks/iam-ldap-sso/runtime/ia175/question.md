# [Staging Promotion Blocker] SSSD Domain Profile: idx (sssd)

Release automation paused promotion for **SSSD Domain Profile: idx (sssd)** (`IA175`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/sssd/conf.d/idx.conf`
- **Validation check:** Expects **`[domain/idx.internal]`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/sssd/conf.d/idx.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.

# [Staging Promotion Blocker] SSSD Domain Profile: git (sssd)

Release automation paused promotion for **SSSD Domain Profile: git (sssd)** (`IA167`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/sssd/conf.d/git.conf`
- **Validation check:** Expects **`[domain/git.internal]`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/sssd/conf.d/git.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.

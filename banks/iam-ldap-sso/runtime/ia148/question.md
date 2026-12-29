# [Staging Promotion Blocker] SSSD Domain Profile: core (sssd)

Release automation paused promotion for **SSSD Domain Profile: core (sssd)** (`IA148`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/sssd/conf.d/core.conf`
- **Validation check:** Expects **`[domain/core.internal]`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/sssd/conf.d/core.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.

# [Staging Promotion Blocker] SSSD Domain Profile: gql (sssd)

Release automation paused promotion for **SSSD Domain Profile: gql (sssd)** (`IA168`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/sssd/conf.d/gql.conf`
- **Validation check:** Expects **`[domain/gql.internal]`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/sssd/conf.d/gql.conf` in place.
- Re-verify the updated file contents and ensure no stale value remains.

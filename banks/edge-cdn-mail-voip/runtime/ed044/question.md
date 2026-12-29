# [Staging Promotion Blocker] Postfix Transport Map: gql (postfix)

Release automation paused promotion for **Postfix Transport Map: gql (postfix)** (`ED044`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/postfix/maps/gql.cf`
- **Validation check:** Expects **`gql.corp.internal`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/postfix/maps/gql.cf` in place.
- Re-verify the updated file contents and ensure no stale value remains.

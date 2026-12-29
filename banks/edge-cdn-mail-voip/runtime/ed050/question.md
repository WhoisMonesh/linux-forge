# [Staging Promotion Blocker] Postfix Transport Map: iam (postfix)

Release automation paused promotion for **Postfix Transport Map: iam (postfix)** (`ED050`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/postfix/maps/iam.cf`
- **Validation check:** Expects **`iam.corp.internal`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/postfix/maps/iam.cf` in place.
- Re-verify the updated file contents and ensure no stale value remains.

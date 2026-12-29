# [Staging Promotion Blocker] Postfix Transport Map: auto (postfix)

Release automation paused promotion for **Postfix Transport Map: auto (postfix)** (`ED008`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/postfix/maps/auto.cf`
- **Validation check:** Expects **`auto.corp.internal`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/postfix/maps/auto.cf` in place.
- Re-verify the updated file contents and ensure no stale value remains.

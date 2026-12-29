# [Staging Promotion Blocker] Postfix Transport Map: log (postfix)

Release automation paused promotion for **Postfix Transport Map: log (postfix)** (`ED058`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/postfix/maps/log.cf`
- **Validation check:** Expects **`log.corp.internal`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/postfix/maps/log.cf` in place.
- Re-verify the updated file contents and ensure no stale value remains.

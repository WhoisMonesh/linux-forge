# [Staging Promotion Blocker] Postfix Transport Map: gw (postfix)

Release automation paused promotion for **Postfix Transport Map: gw (postfix)** (`ED046`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/postfix/maps/gw.cf`
- **Validation check:** Expects **`gw.corp.internal`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/postfix/maps/gw.cf` in place.
- Re-verify the updated file contents and ensure no stale value remains.

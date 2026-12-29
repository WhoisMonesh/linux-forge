# [Staging Promotion Blocker] Postfix Transport Map: geo (postfix)

Release automation paused promotion for **Postfix Transport Map: geo (postfix)** (`ED042`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/postfix/maps/geo.cf`
- **Validation check:** Expects **`geo.corp.internal`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/postfix/maps/geo.cf` in place.
- Re-verify the updated file contents and ensure no stale value remains.

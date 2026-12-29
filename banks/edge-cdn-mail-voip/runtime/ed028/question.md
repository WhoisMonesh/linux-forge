# [Staging Promotion Blocker] Postfix Transport Map: db (postfix)

Release automation paused promotion for **Postfix Transport Map: db (postfix)** (`ED028`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/postfix/maps/db.cf`
- **Validation check:** Expects **`db.corp.internal`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/postfix/maps/db.cf` in place.
- Re-verify the updated file contents and ensure no stale value remains.

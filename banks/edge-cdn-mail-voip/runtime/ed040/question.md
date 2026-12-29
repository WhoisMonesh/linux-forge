# [Staging Promotion Blocker] Postfix Transport Map: form (postfix)

Release automation paused promotion for **Postfix Transport Map: form (postfix)** (`ED040`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/postfix/maps/form.cf`
- **Validation check:** Expects **`form.corp.internal`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/postfix/maps/form.cf` in place.
- Re-verify the updated file contents and ensure no stale value remains.

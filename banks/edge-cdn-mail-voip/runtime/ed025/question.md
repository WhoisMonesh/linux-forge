# [Staging Promotion Blocker] Postfix Transport Map: crm (postfix)

Release automation paused promotion for **Postfix Transport Map: crm (postfix)** (`ED025`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/postfix/maps/crm.cf`
- **Validation check:** Expects **`crm.corp.internal`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/postfix/maps/crm.cf` in place.
- Re-verify the updated file contents and ensure no stale value remains.

# [Staging Promotion Blocker] k6 Performance Script: ha (k6)

Release automation paused promotion for **k6 Performance Script: ha (k6)** (`SR109`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/loadtest/k6/ha.js`
- **Validation check:** Expects **`http://localhost/ha`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/loadtest/k6/ha.js` in place.
- Re-verify the updated file contents and ensure no stale value remains.

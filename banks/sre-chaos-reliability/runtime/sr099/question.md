# [Staging Promotion Blocker] k6 Performance Script: fin (k6)

Release automation paused promotion for **k6 Performance Script: fin (k6)** (`SR099`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/loadtest/k6/fin.js`
- **Validation check:** Expects **`http://localhost/fin`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/loadtest/k6/fin.js` in place.
- Re-verify the updated file contents and ensure no stale value remains.

# [Staging Promotion Blocker] k6 Performance Script: log (k6)

Release automation paused promotion for **k6 Performance Script: log (k6)** (`SR120`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/loadtest/k6/log.js`
- **Validation check:** Expects **`http://localhost/log`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/loadtest/k6/log.js` in place.
- Re-verify the updated file contents and ensure no stale value remains.

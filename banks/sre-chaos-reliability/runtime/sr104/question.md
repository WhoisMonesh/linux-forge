# [Staging Promotion Blocker] k6 Performance Script: geo (k6)

Release automation paused promotion for **k6 Performance Script: geo (k6)** (`SR104`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/loadtest/k6/geo.js`
- **Validation check:** Expects **`http://localhost/geo`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/loadtest/k6/geo.js` in place.
- Re-verify the updated file contents and ensure no stale value remains.

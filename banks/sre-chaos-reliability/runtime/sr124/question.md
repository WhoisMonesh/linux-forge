# [Staging Promotion Blocker] k6 Performance Script: meta (k6)

Release automation paused promotion for **k6 Performance Script: meta (k6)** (`SR124`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/loadtest/k6/meta.js`
- **Validation check:** Expects **`http://localhost/meta`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/loadtest/k6/meta.js` in place.
- Re-verify the updated file contents and ensure no stale value remains.

# [Staging Promotion Blocker] k6 Performance Script: form (k6)

Release automation paused promotion for **k6 Performance Script: form (k6)** (`SR102`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/loadtest/k6/form.js`
- **Validation check:** Expects **`http://localhost/form`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/loadtest/k6/form.js` in place.
- Re-verify the updated file contents and ensure no stale value remains.

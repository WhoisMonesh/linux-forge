# [Staging Promotion Blocker] k6 Performance Script: bill (k6)

Release automation paused promotion for **k6 Performance Script: bill (k6)** (`SR073`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/loadtest/k6/bill.js`
- **Validation check:** Expects **`http://localhost/bill`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/loadtest/k6/bill.js` in place.
- Re-verify the updated file contents and ensure no stale value remains.

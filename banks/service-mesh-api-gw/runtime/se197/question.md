# [Staging Promotion Blocker] Kong Declarative Route: bill (kong)

Release automation paused promotion for **Kong Declarative Route: bill (kong)** (`SE197`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/kong/routes/bill.yaml`
- **Validation check:** Expects **`name: bill-svc`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/kong/routes/bill.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.

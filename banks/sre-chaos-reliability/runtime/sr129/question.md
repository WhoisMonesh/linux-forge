# [Staging Promotion Blocker] Error Budget Policy: app (slo)

Release automation paused promotion for **Error Budget Policy: app (slo)** (`SR129`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/sre/budgets/app.yaml`
- **Validation check:** Expects **`service: app`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/sre/budgets/app.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.

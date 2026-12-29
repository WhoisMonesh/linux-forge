# [Staging Promotion Blocker] Error Budget Policy: calc (slo)

Release automation paused promotion for **Error Budget Policy: calc (slo)** (`SR140`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/sre/budgets/calc.yaml`
- **Validation check:** Expects **`service: calc`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/sre/budgets/calc.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.

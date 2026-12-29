# [Staging Promotion Blocker] Error Budget Policy: idx (slo)

Release automation paused promotion for **Error Budget Policy: idx (slo)** (`SR175`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/sre/budgets/idx.yaml`
- **Validation check:** Expects **`service: idx`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/sre/budgets/idx.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.

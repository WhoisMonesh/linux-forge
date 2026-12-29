# [Staging Promotion Blocker] Error Budget Policy: fin (slo)

Release automation paused promotion for **Error Budget Policy: fin (slo)** (`SR161`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/sre/budgets/fin.yaml`
- **Validation check:** Expects **`service: fin`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/sre/budgets/fin.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.

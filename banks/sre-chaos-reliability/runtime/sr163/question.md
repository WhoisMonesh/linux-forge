# [Staging Promotion Blocker] Error Budget Policy: flow (slo)

Release automation paused promotion for **Error Budget Policy: flow (slo)** (`SR163`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/sre/budgets/flow.yaml`
- **Validation check:** Expects **`service: flow`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/sre/budgets/flow.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.

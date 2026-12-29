# [Staging Promotion Blocker] Error Budget Policy: ha (slo)

Release automation paused promotion for **Error Budget Policy: ha (slo)** (`SR171`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/sre/budgets/ha.yaml`
- **Validation check:** Expects **`service: ha`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/sre/budgets/ha.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.

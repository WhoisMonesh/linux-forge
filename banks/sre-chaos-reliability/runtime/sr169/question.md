# [Staging Promotion Blocker] Error Budget Policy: grpc (slo)

Release automation paused promotion for **Error Budget Policy: grpc (slo)** (`SR169`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/sre/budgets/grpc.yaml`
- **Validation check:** Expects **`service: grpc`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/sre/budgets/grpc.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.

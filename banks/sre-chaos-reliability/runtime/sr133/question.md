# [Staging Promotion Blocker] Error Budget Policy: bak (slo)

Release automation paused promotion for **Error Budget Policy: bak (slo)** (`SR133`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/sre/budgets/bak.yaml`
- **Validation check:** Expects **`service: bak`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/sre/budgets/bak.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.

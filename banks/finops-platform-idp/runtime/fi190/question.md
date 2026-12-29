# [Staging Promotion Blocker] Karpenter NodePool: api (karpenter)

Release automation paused promotion for **Karpenter NodePool: api (karpenter)** (`FI190`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/karpenter/api.yaml`
- **Validation check:** Expects **`name: pool-api`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/karpenter/api.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.

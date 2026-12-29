# [Staging Promotion Blocker] Karpenter NodePool: idx (karpenter)

Release automation paused promotion for **Karpenter NodePool: idx (karpenter)** (`FI237`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/karpenter/idx.yaml`
- **Validation check:** Expects **`name: pool-idx`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/karpenter/idx.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.

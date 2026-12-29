# [Staging Promotion Blocker] Karpenter NodePool: key (karpenter)

Release automation paused promotion for **Karpenter NodePool: key (karpenter)** (`FI242`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/karpenter/key.yaml`
- **Validation check:** Expects **`name: pool-key`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/karpenter/key.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.

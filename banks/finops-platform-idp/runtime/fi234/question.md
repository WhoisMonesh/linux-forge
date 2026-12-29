# [Staging Promotion Blocker] Karpenter NodePool: hook (karpenter)

Release automation paused promotion for **Karpenter NodePool: hook (karpenter)** (`FI234`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/karpenter/hook.yaml`
- **Validation check:** Expects **`name: pool-hook`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/karpenter/hook.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.

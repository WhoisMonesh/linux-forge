# [Staging Promotion Blocker] Karpenter NodePool: crm (karpenter)

Release automation paused promotion for **Karpenter NodePool: crm (karpenter)** (`FI211`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/karpenter/crm.yaml`
- **Validation check:** Expects **`name: pool-crm`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/karpenter/crm.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.

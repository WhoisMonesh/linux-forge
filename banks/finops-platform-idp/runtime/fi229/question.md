# [Staging Promotion Blocker] Karpenter NodePool: git (karpenter)

Release automation paused promotion for **Karpenter NodePool: git (karpenter)** (`FI229`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/karpenter/git.yaml`
- **Validation check:** Expects **`name: pool-git`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/karpenter/git.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.

# [Staging Promotion Blocker] Argo CD Application CR for zeta

Release automation paused promotion for **Argo CD Application CR for zeta** (`CI126`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/argocd/zeta.yaml`
- **Validation check:** Expects **`name: zeta`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/argocd/zeta.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.

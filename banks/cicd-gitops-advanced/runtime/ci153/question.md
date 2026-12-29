# [Staging Promotion Blocker] Argo CD Application CR for harbor

Release automation paused promotion for **Argo CD Application CR for harbor** (`CI153`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/argocd/harbor.yaml`
- **Validation check:** Expects **`name: harbor`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/argocd/harbor.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.

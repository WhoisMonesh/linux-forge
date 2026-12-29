# [Staging Promotion Blocker] Argo CD Application CR for delta

Release automation paused promotion for **Argo CD Application CR for delta** (`CI124`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/argocd/delta.yaml`
- **Validation check:** Expects **`name: delta`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/argocd/delta.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.

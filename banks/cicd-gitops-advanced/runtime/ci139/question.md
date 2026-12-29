# [Staging Promotion Blocker] Argo CD Application CR for core

Release automation paused promotion for **Argo CD Application CR for core** (`CI139`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/argocd/core.yaml`
- **Validation check:** Expects **`name: core`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/argocd/core.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.

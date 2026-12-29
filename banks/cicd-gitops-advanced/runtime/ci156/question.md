# [Staging Promotion Blocker] Argo CD Application CR for iron

Release automation paused promotion for **Argo CD Application CR for iron** (`CI156`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/argocd/iron.yaml`
- **Validation check:** Expects **`name: iron`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/argocd/iron.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.

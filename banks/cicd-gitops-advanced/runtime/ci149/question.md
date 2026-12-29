# [Staging Promotion Blocker] Argo CD Application CR for frost

Release automation paused promotion for **Argo CD Application CR for frost** (`CI149`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/argocd/frost.yaml`
- **Validation check:** Expects **`name: frost`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/argocd/frost.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.

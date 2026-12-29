# [Staging Promotion Blocker] Argo CD Application CR for node

Release automation paused promotion for **Argo CD Application CR for node** (`CI173`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/argocd/node.yaml`
- **Validation check:** Expects **`name: node`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/argocd/node.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.

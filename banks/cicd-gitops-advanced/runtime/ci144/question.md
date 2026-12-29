# [Staging Promotion Blocker] Argo CD Application CR for ember

Release automation paused promotion for **Argo CD Application CR for ember** (`CI144`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/argocd/ember.yaml`
- **Validation check:** Expects **`name: ember`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/argocd/ember.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.

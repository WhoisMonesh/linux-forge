# [Staging Promotion Blocker] Argo CD Application CR for flare

Release automation paused promotion for **Argo CD Application CR for flare** (`CI147`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/argocd/flare.yaml`
- **Validation check:** Expects **`name: flare`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/argocd/flare.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.

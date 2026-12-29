# [Staging Promotion Blocker] Argo CD Application CR for nimbus

Release automation paused promotion for **Argo CD Application CR for nimbus** (`CI172`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/argocd/nimbus.yaml`
- **Validation check:** Expects **`name: nimbus`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/argocd/nimbus.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.

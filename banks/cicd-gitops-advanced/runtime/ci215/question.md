# [Staging Promotion Blocker] Flux Kustomization CR for horizon

Release automation paused promotion for **Flux Kustomization CR for horizon** (`CI215`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/flux/horizon.yaml`
- **Validation check:** Expects **`name: horizon`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/flux/horizon.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.

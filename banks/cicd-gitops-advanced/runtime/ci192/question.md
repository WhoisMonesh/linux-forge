# [Staging Promotion Blocker] Flux Kustomization CR for bridge

Release automation paused promotion for **Flux Kustomization CR for bridge** (`CI192`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/flux/bridge.yaml`
- **Validation check:** Expects **`name: bridge`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/flux/bridge.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.

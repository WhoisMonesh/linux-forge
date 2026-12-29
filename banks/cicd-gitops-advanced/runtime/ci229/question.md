# [Staging Promotion Blocker] Flux Kustomization CR for mesh

Release automation paused promotion for **Flux Kustomization CR for mesh** (`CI229`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/flux/mesh.yaml`
- **Validation check:** Expects **`name: mesh`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/flux/mesh.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.

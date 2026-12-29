# [Staging Promotion Blocker] Flux Kustomization CR for drift

Release automation paused promotion for **Flux Kustomization CR for drift** (`CI201`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/flux/drift.yaml`
- **Validation check:** Expects **`name: drift`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/flux/drift.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.

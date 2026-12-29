# [Staging Promotion Blocker] Flux Kustomization CR for origin

Release automation paused promotion for **Flux Kustomization CR for origin** (`CI238`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/flux/origin.yaml`
- **Validation check:** Expects **`name: origin`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/flux/origin.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.

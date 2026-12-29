# [Staging Promotion Blocker] Flux Kustomization CR for oxide

Release automation paused promotion for **Flux Kustomization CR for oxide** (`CI239`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/flux/oxide.yaml`
- **Validation check:** Expects **`name: oxide`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/flux/oxide.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.

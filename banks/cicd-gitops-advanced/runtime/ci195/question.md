# [Staging Promotion Blocker] Flux Kustomization CR for cipher

Release automation paused promotion for **Flux Kustomization CR for cipher** (`CI195`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/flux/cipher.yaml`
- **Validation check:** Expects **`name: cipher`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/flux/cipher.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.

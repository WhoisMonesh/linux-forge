# [Staging Promotion Blocker] Trivy Security Gate Config for iron

Release automation paused promotion for **Trivy Security Gate Config for iron** (`CI276`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/trivy/iron.yaml`
- **Validation check:** Expects **`scan target: iron`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/trivy/iron.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.

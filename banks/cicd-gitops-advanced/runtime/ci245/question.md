# [Staging Promotion Blocker] Trivy Security Gate Config for epsilon

Release automation paused promotion for **Trivy Security Gate Config for epsilon** (`CI245`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/trivy/epsilon.yaml`
- **Validation check:** Expects **`scan target: epsilon`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/trivy/epsilon.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.

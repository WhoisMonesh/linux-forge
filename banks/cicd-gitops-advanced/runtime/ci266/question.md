# [Staging Promotion Blocker] Trivy Security Gate Config for fiber

Release automation paused promotion for **Trivy Security Gate Config for fiber** (`CI266`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/gitops/trivy/fiber.yaml`
- **Validation check:** Expects **`scan target: fiber`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/gitops/trivy/fiber.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.

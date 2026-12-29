# [Staging Promotion Blocker] Terraform Module Call: redis

Release automation paused promotion for **Terraform Module Call: redis** (`T064`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/terraform/modules/redis/main.tf`
- **Validation check:** Expects **`module "redis"`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/terraform/modules/redis/main.tf` in place.
- Re-verify the updated file contents and ensure no stale value remains.

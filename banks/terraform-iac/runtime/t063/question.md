# [Staging Promotion Blocker] Terraform Module Call: rds

Release automation paused promotion for **Terraform Module Call: rds** (`T063`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/terraform/modules/rds/main.tf`
- **Validation check:** Expects **`module "rds"`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/terraform/modules/rds/main.tf` in place.
- Re-verify the updated file contents and ensure no stale value remains.

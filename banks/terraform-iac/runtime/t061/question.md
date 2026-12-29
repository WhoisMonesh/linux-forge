# [Staging Promotion Blocker] Terraform Module Call: vpc

Release automation paused promotion for **Terraform Module Call: vpc** (`T061`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/terraform/modules/vpc/main.tf`
- **Validation check:** Expects **`module "vpc"`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/terraform/modules/vpc/main.tf` in place.
- Re-verify the updated file contents and ensure no stale value remains.

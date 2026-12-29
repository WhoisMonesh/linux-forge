# [Staging Promotion Blocker] Terraform Module Call: lambda_fn

Release automation paused promotion for **Terraform Module Call: lambda_fn** (`T079`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/terraform/modules/lambda_fn/main.tf`
- **Validation check:** Expects **`module "lambda_fn"`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/terraform/modules/lambda_fn/main.tf` in place.
- Re-verify the updated file contents and ensure no stale value remains.

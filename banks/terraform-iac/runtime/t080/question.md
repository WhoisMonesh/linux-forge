# [Staging Promotion Blocker] Terraform Module Call: api_gateway

Release automation paused promotion for **Terraform Module Call: api_gateway** (`T080`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/terraform/modules/api_gateway/main.tf`
- **Validation check:** Expects **`module "api_gateway"`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/terraform/modules/api_gateway/main.tf` in place.
- Re-verify the updated file contents and ensure no stale value remains.

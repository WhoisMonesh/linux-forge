# [Staging Promotion Blocker] Terraform Module Call: acm_cert

Release automation paused promotion for **Terraform Module Call: acm_cert** (`T074`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/terraform/modules/acm_cert/main.tf`
- **Validation check:** Expects **`module "acm_cert"`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/terraform/modules/acm_cert/main.tf` in place.
- Re-verify the updated file contents and ensure no stale value remains.

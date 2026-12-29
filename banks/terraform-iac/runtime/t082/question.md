# [Staging Promotion Blocker] Terraform Module Call: opensearch

Release automation paused promotion for **Terraform Module Call: opensearch** (`T082`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/terraform/modules/opensearch/main.tf`
- **Validation check:** Expects **`module "opensearch"`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/terraform/modules/opensearch/main.tf` in place.
- Re-verify the updated file contents and ensure no stale value remains.

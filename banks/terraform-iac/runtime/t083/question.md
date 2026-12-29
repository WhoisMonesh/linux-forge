# [Staging Promotion Blocker] Terraform Module Call: kafka_msk

Release automation paused promotion for **Terraform Module Call: kafka_msk** (`T083`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/terraform/modules/kafka_msk/main.tf`
- **Validation check:** Expects **`module "kafka_msk"`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/terraform/modules/kafka_msk/main.tf` in place.
- Re-verify the updated file contents and ensure no stale value remains.

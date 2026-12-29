# [Staging Promotion Blocker] Terraform Variable: replica_count (number)

Release automation paused promotion for **Terraform Variable: replica_count (number)** (`T052`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/terraform/vars/replica_count.tf`
- **Validation check:** Expects **`variable "replica_count"`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/terraform/vars/replica_count.tf` in place.
- Re-verify the updated file contents and ensure no stale value remains.

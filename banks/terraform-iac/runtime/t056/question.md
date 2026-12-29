# [Staging Promotion Blocker] Terraform Variable: bucket_versioning (bool)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Release automation paused promotion for **Terraform Variable: bucket_versioning (bool)** (`T056`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/terraform/vars/bucket_versioning.tf`
- **Validation check:** Expects **`variable "bucket_versioning"`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/terraform/vars/bucket_versioning.tf` in place.
- Re-verify the updated file contents and ensure no stale value remains.

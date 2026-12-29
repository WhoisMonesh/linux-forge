# [Staging Promotion Blocker] AWS IAM Least-Privilege Policy for cedar

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Release automation paused promotion for **AWS IAM Least-Privilege Policy for cedar** (`CL014`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/aws/iam/cedar.json`
- **Validation check:** Expects **`arn:aws:s3:::cedar-bucket/*`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/aws/iam/cedar.json` in place.
- Re-verify the updated file contents and ensure no stale value remains.

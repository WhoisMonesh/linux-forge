# [Staging Promotion Blocker] AWS IAM Least-Privilege Policy for core

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Release automation paused promotion for **AWS IAM Least-Privilege Policy for core** (`CL019`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/aws/iam/core.json`
- **Validation check:** Expects **`arn:aws:s3:::core-bucket/*`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/aws/iam/core.json` in place.
- Re-verify the updated file contents and ensure no stale value remains.

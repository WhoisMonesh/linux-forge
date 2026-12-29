# [Staging Promotion Blocker] AWS IAM Least-Privilege Policy for fusion

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Release automation paused promotion for **AWS IAM Least-Privilege Policy for fusion** (`CL030`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/aws/iam/fusion.json`
- **Validation check:** Expects **`arn:aws:s3:::fusion-bucket/*`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/aws/iam/fusion.json` in place.
- Re-verify the updated file contents and ensure no stale value remains.

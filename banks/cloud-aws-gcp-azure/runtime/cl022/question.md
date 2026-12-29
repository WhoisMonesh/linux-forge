# [Staging Promotion Blocker] AWS IAM Least-Privilege Policy for echo

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Release automation paused promotion for **AWS IAM Least-Privilege Policy for echo** (`CL022`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/aws/iam/echo.json`
- **Validation check:** Expects **`arn:aws:s3:::echo-bucket/*`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/aws/iam/echo.json` in place.
- Re-verify the updated file contents and ensure no stale value remains.

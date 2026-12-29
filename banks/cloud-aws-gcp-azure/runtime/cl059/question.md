# [Staging Promotion Blocker] AWS IAM Least-Privilege Policy for oxide

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Release automation paused promotion for **AWS IAM Least-Privilege Policy for oxide** (`CL059`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/aws/iam/oxide.json`
- **Validation check:** Expects **`arn:aws:s3:::oxide-bucket/*`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/aws/iam/oxide.json` in place.
- Re-verify the updated file contents and ensure no stale value remains.

# [Staging Promotion Blocker] AWS IAM Least-Privilege Policy for atlas

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Release automation paused promotion for **AWS IAM Least-Privilege Policy for atlas** (`CL010`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/aws/iam/atlas.json`
- **Validation check:** Expects **`arn:aws:s3:::atlas-bucket/*`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/aws/iam/atlas.json` in place.
- Re-verify the updated file contents and ensure no stale value remains.

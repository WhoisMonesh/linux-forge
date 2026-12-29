# [Staging Promotion Blocker] AWS IAM Least-Privilege Policy for lattice

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Release automation paused promotion for **AWS IAM Least-Privilege Policy for lattice** (`CL042`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/aws/iam/lattice.json`
- **Validation check:** Expects **`arn:aws:s3:::lattice-bucket/*`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/aws/iam/lattice.json` in place.
- Re-verify the updated file contents and ensure no stale value remains.

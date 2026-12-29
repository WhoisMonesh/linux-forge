# [On-Call Handoff] AWS IAM Least-Privilege Policy for beta

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Previous on-call escalated **AWS IAM Least-Privilege Policy for beta** (`CL002`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/cloud/aws/iam/beta.json`
- **Goal:** Ensure **`arn:aws:s3:::beta-bucket/*`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/cloud/aws/iam/beta.json` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

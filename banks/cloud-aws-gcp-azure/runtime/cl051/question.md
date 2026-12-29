# [On-Call Handoff] AWS IAM Least-Privilege Policy for nexus

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Previous on-call escalated **AWS IAM Least-Privilege Policy for nexus** (`CL051`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/cloud/aws/iam/nexus.json`
- **Goal:** Ensure **`arn:aws:s3:::nexus-bucket/*`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/cloud/aws/iam/nexus.json` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

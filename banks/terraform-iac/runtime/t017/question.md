# [On-Call Handoff] Terraform Resource: aws_lb.alb

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Previous on-call escalated **Terraform Resource: aws_lb.alb** (`T017`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/terraform/resources/aws_lb_alb.tf`
- **Goal:** Ensure **`resource "aws_lb" "alb"`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/terraform/resources/aws_lb_alb.tf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

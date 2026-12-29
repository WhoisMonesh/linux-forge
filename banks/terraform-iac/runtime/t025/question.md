# [SEV-2 Alert] Terraform Resource: aws_autoscaling_group.web

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Automated health checks flagged **Terraform Resource: aws_autoscaling_group.web** (`T025`) after a routine config audit.

- **Affected file:** `/opt/terraform/resources/aws_autoscaling_group_web.tf`
- **Symptom:** Service compliance verification failed because the expected setting **`resource "aws_autoscaling_group" "web"`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/terraform/resources/aws_autoscaling_group_web.tf` and remediate the faulty directive so **`resource "aws_autoscaling_group" "web"`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

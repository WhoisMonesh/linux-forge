# [SEV-2 Alert] Terraform Resource: aws_instance.web

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Automated health checks flagged **Terraform Resource: aws_instance.web** (`T007`) after a routine config audit.

- **Affected file:** `/opt/terraform/resources/aws_instance_web.tf`
- **Symptom:** Service compliance verification failed because the expected setting **`resource "aws_instance" "web"`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/terraform/resources/aws_instance_web.tf` and remediate the faulty directive so **`resource "aws_instance" "web"`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

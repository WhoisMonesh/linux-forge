# [SEV-2 Alert] Terraform Resource: aws_subnet.public_a

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Automated health checks flagged **Terraform Resource: aws_subnet.public_a** (`T002`) after a routine config audit.

- **Affected file:** `/opt/terraform/resources/aws_subnet_public_a.tf`
- **Symptom:** Service compliance verification failed because the expected setting **`resource "aws_subnet" "public_a"`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/terraform/resources/aws_subnet_public_a.tf` and remediate the faulty directive so **`resource "aws_subnet" "public_a"`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

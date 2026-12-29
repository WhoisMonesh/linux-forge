# [SEV-2 Alert] Terraform Resource: aws_sns_topic.alerts

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Automated health checks flagged **Terraform Resource: aws_sns_topic.alerts** (`T028`) after a routine config audit.

- **Affected file:** `/opt/terraform/resources/aws_sns_topic_alerts.tf`
- **Symptom:** Service compliance verification failed because the expected setting **`resource "aws_sns_topic" "alerts"`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/terraform/resources/aws_sns_topic_alerts.tf` and remediate the faulty directive so **`resource "aws_sns_topic" "alerts"`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

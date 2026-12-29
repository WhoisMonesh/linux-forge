# [Post-Deploy Regression] Terraform Resource: aws_sqs_queue.jobs

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Following the latest release window, canary verification caught a regression on **Terraform Resource: aws_sqs_queue.jobs** (`T027`).

- **Host / File:** `/opt/terraform/resources/aws_sqs_queue_jobs.tf`
- **Expected baseline:** **`resource "aws_sqs_queue" "jobs"`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/terraform/resources/aws_sqs_queue_jobs.tf` without replacing the entire file with a stub.
- Restore **`resource "aws_sqs_queue" "jobs"`** and confirm the configuration parses cleanly.

# [Post-Deploy Regression] Terraform Resource: aws_cloudwatch_log_group.app

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Following the latest release window, canary verification caught a regression on **Terraform Resource: aws_cloudwatch_log_group.app** (`T024`).

- **Host / File:** `/opt/terraform/resources/aws_cloudwatch_log_group_app.tf`
- **Expected baseline:** **`resource "aws_cloudwatch_log_group" "app"`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/terraform/resources/aws_cloudwatch_log_group_app.tf` without replacing the entire file with a stub.
- Restore **`resource "aws_cloudwatch_log_group" "app"`** and confirm the configuration parses cleanly.

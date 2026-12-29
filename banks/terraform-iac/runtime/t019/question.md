# [Post-Deploy Regression] Terraform Resource: aws_route53_zone.corp

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Following the latest release window, canary verification caught a regression on **Terraform Resource: aws_route53_zone.corp** (`T019`).

- **Host / File:** `/opt/terraform/resources/aws_route53_zone_corp.tf`
- **Expected baseline:** **`resource "aws_route53_zone" "corp"`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/terraform/resources/aws_route53_zone_corp.tf` without replacing the entire file with a stub.
- Restore **`resource "aws_route53_zone" "corp"`** and confirm the configuration parses cleanly.

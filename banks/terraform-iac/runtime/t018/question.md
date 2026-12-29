# [Post-Deploy Regression] Terraform Resource: aws_lb_target_group.api

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Following the latest release window, canary verification caught a regression on **Terraform Resource: aws_lb_target_group.api** (`T018`).

- **Host / File:** `/opt/terraform/resources/aws_lb_target_group_api.tf`
- **Expected baseline:** **`resource "aws_lb_target_group" "api"`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/terraform/resources/aws_lb_target_group_api.tf` without replacing the entire file with a stub.
- Restore **`resource "aws_lb_target_group" "api"`** and confirm the configuration parses cleanly.

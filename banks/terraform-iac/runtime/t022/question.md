# [Post-Deploy Regression] Terraform Resource: aws_iam_role.ci_deploy

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Following the latest release window, canary verification caught a regression on **Terraform Resource: aws_iam_role.ci_deploy** (`T022`).

- **Host / File:** `/opt/terraform/resources/aws_iam_role_ci_deploy.tf`
- **Expected baseline:** **`resource "aws_iam_role" "ci_deploy"`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/terraform/resources/aws_iam_role_ci_deploy.tf` without replacing the entire file with a stub.
- Restore **`resource "aws_iam_role" "ci_deploy"`** and confirm the configuration parses cleanly.

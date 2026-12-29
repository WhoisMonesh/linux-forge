# [Post-Deploy Regression] Terraform Resource: aws_iam_role.eks_node

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Following the latest release window, canary verification caught a regression on **Terraform Resource: aws_iam_role.eks_node** (`T021`).

- **Host / File:** `/opt/terraform/resources/aws_iam_role_eks_node.tf`
- **Expected baseline:** **`resource "aws_iam_role" "eks_node"`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/terraform/resources/aws_iam_role_eks_node.tf` without replacing the entire file with a stub.
- Restore **`resource "aws_iam_role" "eks_node"`** and confirm the configuration parses cleanly.

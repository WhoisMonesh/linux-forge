# [Change Request] Terraform Resource: aws_vpc.main

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Production change ticket **CR-8558** requires bringing **`Terraform Resource: aws_vpc.main`** back into baseline compliance.

- **Target config:** `/opt/terraform/resources/aws_vpc_main.tf`
- **Required state:** Must enforce **`resource "aws_vpc" "main"`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/terraform/resources/aws_vpc_main.tf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

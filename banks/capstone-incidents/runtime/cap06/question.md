# [SEV-1] Terraform Production Drift: Provider + Resource + Variable

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Primary Node `{{.node}}`

`terraform validate` is failing in `/opt/terraform/prod` due to drifted resource and variable blocks.

**Scope & Acceptance Criteria:**
1. Fix `legacy_backend_block` in `/opt/terraform/prod/main.tf` to `resource "aws_vpc" "prod"`.
2. Fix `variable "legacy_region_var"` in `/opt/terraform/prod/variables.tf` to `variable "aws_region"`.
3. Confirm `terraform validate` exits cleanly.

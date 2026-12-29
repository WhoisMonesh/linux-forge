# [Staging Promotion Blocker] Terraform Resource: aws_internet_gateway.igw

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Release automation paused promotion for **Terraform Resource: aws_internet_gateway.igw** (`T004`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/terraform/resources/aws_internet_gateway_igw.tf`
- **Validation check:** Expects **`resource "aws_internet_gateway" "igw"`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/terraform/resources/aws_internet_gateway_igw.tf` in place.
- Re-verify the updated file contents and ensure no stale value remains.

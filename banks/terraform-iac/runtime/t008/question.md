# [Staging Promotion Blocker] Terraform Resource: aws_instance.bastion

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Release automation paused promotion for **Terraform Resource: aws_instance.bastion** (`T008`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/terraform/resources/aws_instance_bastion.tf`
- **Validation check:** Expects **`resource "aws_instance" "bastion"`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/terraform/resources/aws_instance_bastion.tf` in place.
- Re-verify the updated file contents and ensure no stale value remains.

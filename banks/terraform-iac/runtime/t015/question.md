# [On-Call Handoff] Terraform Resource: aws_eks_cluster.core

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Previous on-call escalated **Terraform Resource: aws_eks_cluster.core** (`T015`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/terraform/resources/aws_eks_cluster_core.tf`
- **Goal:** Ensure **`resource "aws_eks_cluster" "core"`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/terraform/resources/aws_eks_cluster_core.tf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

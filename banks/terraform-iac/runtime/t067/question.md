# [Change Request] Terraform Module Call: iam_role

Production change ticket **CR-9420** requires bringing **`Terraform Module Call: iam_role`** back into baseline compliance.

- **Target config:** `/opt/terraform/modules/iam_role/main.tf`
- **Required state:** Must enforce **`module "iam_role"`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/terraform/modules/iam_role/main.tf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

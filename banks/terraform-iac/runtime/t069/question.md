# [Change Request] Terraform Module Call: ecr_repo

Production change ticket **CR-7759** requires bringing **`Terraform Module Call: ecr_repo`** back into baseline compliance.

- **Target config:** `/opt/terraform/modules/ecr_repo/main.tf`
- **Required state:** Must enforce **`module "ecr_repo"`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/terraform/modules/ecr_repo/main.tf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

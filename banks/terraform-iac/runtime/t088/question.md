# [Change Request] Terraform Module Call: argocd_addon

Production change ticket **CR-2319** requires bringing **`Terraform Module Call: argocd_addon`** back into baseline compliance.

- **Target config:** `/opt/terraform/modules/argocd_addon/main.tf`
- **Required state:** Must enforce **`module "argocd_addon"`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/terraform/modules/argocd_addon/main.tf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

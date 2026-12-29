# [Change Request] Terraform Module Call: prometheus_amp

Production change ticket **CR-7503** requires bringing **`Terraform Module Call: prometheus_amp`** back into baseline compliance.

- **Target config:** `/opt/terraform/modules/prometheus_amp/main.tf`
- **Required state:** Must enforce **`module "prometheus_amp"`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/terraform/modules/prometheus_amp/main.tf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

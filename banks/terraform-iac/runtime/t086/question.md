# [Compliance Audit Finding] Terraform Module Call: grafana_amg

Internal security & reliability review raised finding **AUD-9509** for **Terraform Module Call: grafana_amg**.

- **Evidence path:** `/opt/terraform/modules/grafana_amg/main.tf`
- **Control requirement:** Configuration must explicitly enforce **`module "grafana_amg"`**.

**Acceptance Criteria:**
- Audit `/opt/terraform/modules/grafana_amg/main.tf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

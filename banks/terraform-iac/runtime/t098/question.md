# [Change Request] TF Security Group: Grafana Dashboard SG

Production change ticket **CR-9854** requires bringing **`TF Security Group: Grafana Dashboard SG`** back into baseline compliance.

- **Target config:** `/opt/terraform/security/sg_grafana_ui.tf`
- **Required state:** Must enforce **`from_port = 3000`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/terraform/security/sg_grafana_ui.tf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

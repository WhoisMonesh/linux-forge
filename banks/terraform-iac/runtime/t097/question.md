# [Compliance Audit Finding] TF Security Group: Prometheus Scrape SG

Internal security & reliability review raised finding **AUD-9429** for **TF Security Group: Prometheus Scrape SG**.

- **Evidence path:** `/opt/terraform/security/sg_prom_scrape.tf`
- **Control requirement:** Configuration must explicitly enforce **`from_port = 9090`**.

**Acceptance Criteria:**
- Audit `/opt/terraform/security/sg_prom_scrape.tf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

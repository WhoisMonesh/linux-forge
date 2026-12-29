# [Compliance Audit Finding] Terraform Resource: google_compute_network.vpc

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Internal security & reliability review raised finding **AUD-8992** for **Terraform Resource: google_compute_network.vpc**.

- **Evidence path:** `/opt/terraform/resources/google_compute_network_vpc.tf`
- **Control requirement:** Configuration must explicitly enforce **`resource "google_compute_network" "vpc"`**.

**Acceptance Criteria:**
- Audit `/opt/terraform/resources/google_compute_network_vpc.tf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

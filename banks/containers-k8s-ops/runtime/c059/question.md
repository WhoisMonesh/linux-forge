# [Compliance Audit Finding] K8s Service: catalog-svc

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Internal security & reliability review raised finding **AUD-6280** for **K8s Service: catalog-svc**.

- **Evidence path:** `/opt/k8s/service-catalog-svc.yaml`
- **Control requirement:** Configuration must explicitly enforce **`kind: Service`**.

**Acceptance Criteria:**
- Audit `/opt/k8s/service-catalog-svc.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

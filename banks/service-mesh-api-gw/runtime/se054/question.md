# [Compliance Audit Finding] Istio VirtualService: inv (istio)

Internal security & reliability review raised finding **AUD-1934** for **Istio VirtualService: inv (istio)**.

- **Evidence path:** `/opt/mesh/istio/vs-inv.yaml`
- **Control requirement:** Configuration must explicitly enforce **`inv.svc.cluster.local`**.

**Acceptance Criteria:**
- Audit `/opt/mesh/istio/vs-inv.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

# [Compliance Audit Finding] Istio VirtualService: ha (istio)

Internal security & reliability review raised finding **AUD-7102** for **Istio VirtualService: ha (istio)**.

- **Evidence path:** `/opt/mesh/istio/vs-ha.yaml`
- **Control requirement:** Configuration must explicitly enforce **`ha.svc.cluster.local`**.

**Acceptance Criteria:**
- Audit `/opt/mesh/istio/vs-ha.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

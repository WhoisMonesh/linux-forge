# [Compliance Audit Finding] Istio VirtualService: cache (istio)

Internal security & reliability review raised finding **AUD-6497** for **Istio VirtualService: cache (istio)**.

- **Evidence path:** `/opt/mesh/istio/vs-cache.yaml`
- **Control requirement:** Configuration must explicitly enforce **`cache.svc.cluster.local`**.

**Acceptance Criteria:**
- Audit `/opt/mesh/istio/vs-cache.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

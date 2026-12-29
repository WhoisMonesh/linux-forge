# [Compliance Audit Finding] Istio VirtualService: cart (istio)

Internal security & reliability review raised finding **AUD-5839** for **Istio VirtualService: cart (istio)**.

- **Evidence path:** `/opt/mesh/istio/vs-cart.yaml`
- **Control requirement:** Configuration must explicitly enforce **`cart.svc.cluster.local`**.

**Acceptance Criteria:**
- Audit `/opt/mesh/istio/vs-cart.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

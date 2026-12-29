# [Compliance Audit Finding] Istio VirtualService: acct (istio)

Internal security & reliability review raised finding **AUD-4825** for **Istio VirtualService: acct (istio)**.

- **Evidence path:** `/opt/mesh/istio/vs-acct.yaml`
- **Control requirement:** Configuration must explicitly enforce **`acct.svc.cluster.local`**.

**Acceptance Criteria:**
- Audit `/opt/mesh/istio/vs-acct.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

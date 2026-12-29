# [Compliance Audit Finding] Istio mTLS PeerAuth: flow (mtls)

Internal security & reliability review raised finding **AUD-4785** for **Istio mTLS PeerAuth: flow (mtls)**.

- **Evidence path:** `/opt/mesh/mtls/pa-flow.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: flow-strict`**.

**Acceptance Criteria:**
- Audit `/opt/mesh/mtls/pa-flow.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

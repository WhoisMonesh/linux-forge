# [Compliance Audit Finding] Istio mTLS PeerAuth: grpc (mtls)

Internal security & reliability review raised finding **AUD-6523** for **Istio mTLS PeerAuth: grpc (mtls)**.

- **Evidence path:** `/opt/mesh/mtls/pa-grpc.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: grpc-strict`**.

**Acceptance Criteria:**
- Audit `/opt/mesh/mtls/pa-grpc.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

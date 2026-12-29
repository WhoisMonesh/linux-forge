# [Compliance Audit Finding] Istio mTLS PeerAuth: batch (mtls)

Internal security & reliability review raised finding **AUD-5384** for **Istio mTLS PeerAuth: batch (mtls)**.

- **Evidence path:** `/opt/mesh/mtls/pa-batch.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: batch-strict`**.

**Acceptance Criteria:**
- Audit `/opt/mesh/mtls/pa-batch.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

# [Compliance Audit Finding] Istio mTLS PeerAuth: img (mtls)

Internal security & reliability review raised finding **AUD-4863** for **Istio mTLS PeerAuth: img (mtls)**.

- **Evidence path:** `/opt/mesh/mtls/pa-img.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: img-strict`**.

**Acceptance Criteria:**
- Audit `/opt/mesh/mtls/pa-img.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

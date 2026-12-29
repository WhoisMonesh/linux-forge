# [Compliance Audit Finding] Istio mTLS PeerAuth: cms (mtls)

Internal security & reliability review raised finding **AUD-6400** for **Istio mTLS PeerAuth: cms (mtls)**.

- **Evidence path:** `/opt/mesh/mtls/pa-cms.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: cms-strict`**.

**Acceptance Criteria:**
- Audit `/opt/mesh/mtls/pa-cms.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

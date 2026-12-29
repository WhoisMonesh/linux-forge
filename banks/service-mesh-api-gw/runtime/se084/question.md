# [Compliance Audit Finding] Istio mTLS PeerAuth: cli (mtls)

Internal security & reliability review raised finding **AUD-6137** for **Istio mTLS PeerAuth: cli (mtls)**.

- **Evidence path:** `/opt/mesh/mtls/pa-cli.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: cli-strict`**.

**Acceptance Criteria:**
- Audit `/opt/mesh/mtls/pa-cli.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

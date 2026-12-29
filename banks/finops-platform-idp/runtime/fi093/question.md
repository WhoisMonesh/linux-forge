# [Compliance Audit Finding] Crossplane Resource Claim: edge (xplane)

Internal security & reliability review raised finding **AUD-2510** for **Crossplane Resource Claim: edge (xplane)**.

- **Evidence path:** `/opt/idp/crossplane/edge.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: edge-db`**.

**Acceptance Criteria:**
- Audit `/opt/idp/crossplane/edge.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

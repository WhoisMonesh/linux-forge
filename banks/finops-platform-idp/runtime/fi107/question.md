# [Compliance Audit Finding] Crossplane Resource Claim: grpc (xplane)

Internal security & reliability review raised finding **AUD-2805** for **Crossplane Resource Claim: grpc (xplane)**.

- **Evidence path:** `/opt/idp/crossplane/grpc.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: grpc-db`**.

**Acceptance Criteria:**
- Audit `/opt/idp/crossplane/grpc.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

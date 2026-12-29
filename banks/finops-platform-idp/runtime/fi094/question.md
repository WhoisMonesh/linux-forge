# [Compliance Audit Finding] Crossplane Resource Claim: etl (xplane)

Internal security & reliability review raised finding **AUD-6764** for **Crossplane Resource Claim: etl (xplane)**.

- **Evidence path:** `/opt/idp/crossplane/etl.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: etl-db`**.

**Acceptance Criteria:**
- Audit `/opt/idp/crossplane/etl.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

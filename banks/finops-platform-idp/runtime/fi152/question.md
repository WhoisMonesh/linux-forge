# [Compliance Audit Finding] KEDA ScaledObject: db (keda)

Internal security & reliability review raised finding **AUD-5847** for **KEDA ScaledObject: db (keda)**.

- **Evidence path:** `/opt/idp/keda/db.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: db-scale`**.

**Acceptance Criteria:**
- Audit `/opt/idp/keda/db.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

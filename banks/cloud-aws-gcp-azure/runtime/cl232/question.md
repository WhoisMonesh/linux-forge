# [Compliance Audit Finding] Azure ARM/Bicep Storage Spec for nimbus

Internal security & reliability review raised finding **AUD-1287** for **Azure ARM/Bicep Storage Spec for nimbus**.

- **Evidence path:** `/opt/cloud/azure/nimbus.bicep`
- **Control requirement:** Configuration must explicitly enforce **`stgnimbuslf`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/azure/nimbus.bicep`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

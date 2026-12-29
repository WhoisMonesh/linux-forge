# [Compliance Audit Finding] Azure ARM/Bicep Storage Spec for lattice

Internal security & reliability review raised finding **AUD-8033** for **Azure ARM/Bicep Storage Spec for lattice**.

- **Evidence path:** `/opt/cloud/azure/lattice.bicep`
- **Control requirement:** Configuration must explicitly enforce **`stglatticelf`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/azure/lattice.bicep`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

# [Compliance Audit Finding] Azure ARM/Bicep Storage Spec for beacon

Internal security & reliability review raised finding **AUD-6914** for **Azure ARM/Bicep Storage Spec for beacon**.

- **Evidence path:** `/opt/cloud/azure/beacon.bicep`
- **Control requirement:** Configuration must explicitly enforce **`stgbeaconlf`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/azure/beacon.bicep`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

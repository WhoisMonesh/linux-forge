# [Compliance Audit Finding] Azure ARM/Bicep Storage Spec for falcon

Internal security & reliability review raised finding **AUD-1929** for **Azure ARM/Bicep Storage Spec for falcon**.

- **Evidence path:** `/opt/cloud/azure/falcon.bicep`
- **Control requirement:** Configuration must explicitly enforce **`stgfalconlf`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/azure/falcon.bicep`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

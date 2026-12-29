# [Compliance Audit Finding] Azure ARM/Bicep Storage Spec for meadow

Internal security & reliability review raised finding **AUD-1651** for **Azure ARM/Bicep Storage Spec for meadow**.

- **Evidence path:** `/opt/cloud/azure/meadow.bicep`
- **Control requirement:** Configuration must explicitly enforce **`stgmeadowlf`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/azure/meadow.bicep`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

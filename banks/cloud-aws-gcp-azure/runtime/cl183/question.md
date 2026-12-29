# [Compliance Audit Finding] Azure ARM/Bicep Storage Spec for gamma

Internal security & reliability review raised finding **AUD-4379** for **Azure ARM/Bicep Storage Spec for gamma**.

- **Evidence path:** `/opt/cloud/azure/gamma.bicep`
- **Control requirement:** Configuration must explicitly enforce **`stggammalf`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/azure/gamma.bicep`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

# [Compliance Audit Finding] Azure ARM/Bicep Storage Spec for lens

Internal security & reliability review raised finding **AUD-4176** for **Azure ARM/Bicep Storage Spec for lens**.

- **Evidence path:** `/opt/cloud/azure/lens.bicep`
- **Control requirement:** Configuration must explicitly enforce **`stglenslf`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/azure/lens.bicep`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

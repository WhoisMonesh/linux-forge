# [Compliance Audit Finding] Azure ARM/Bicep Storage Spec for flare

Internal security & reliability review raised finding **AUD-9916** for **Azure ARM/Bicep Storage Spec for flare**.

- **Evidence path:** `/opt/cloud/azure/flare.bicep`
- **Control requirement:** Configuration must explicitly enforce **`stgflarelf`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/azure/flare.bicep`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

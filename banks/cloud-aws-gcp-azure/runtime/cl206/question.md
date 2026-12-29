# [Compliance Audit Finding] Azure ARM/Bicep Storage Spec for fiber

Internal security & reliability review raised finding **AUD-7431** for **Azure ARM/Bicep Storage Spec for fiber**.

- **Evidence path:** `/opt/cloud/azure/fiber.bicep`
- **Control requirement:** Configuration must explicitly enforce **`stgfiberlf`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/azure/fiber.bicep`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

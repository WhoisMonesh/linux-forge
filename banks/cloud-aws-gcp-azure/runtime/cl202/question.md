# [Compliance Audit Finding] Azure ARM/Bicep Storage Spec for echo

Internal security & reliability review raised finding **AUD-7291** for **Azure ARM/Bicep Storage Spec for echo**.

- **Evidence path:** `/opt/cloud/azure/echo.bicep`
- **Control requirement:** Configuration must explicitly enforce **`stgecholf`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/azure/echo.bicep`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

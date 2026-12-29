# [Compliance Audit Finding] Azure ARM/Bicep Storage Spec for beta

Internal security & reliability review raised finding **AUD-6445** for **Azure ARM/Bicep Storage Spec for beta**.

- **Evidence path:** `/opt/cloud/azure/beta.bicep`
- **Control requirement:** Configuration must explicitly enforce **`stgbetalf`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/azure/beta.bicep`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

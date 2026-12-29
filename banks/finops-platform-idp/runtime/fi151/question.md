# [Compliance Audit Finding] KEDA ScaledObject: data (keda)

Internal security & reliability review raised finding **AUD-6502** for **KEDA ScaledObject: data (keda)**.

- **Evidence path:** `/opt/idp/keda/data.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: data-scale`**.

**Acceptance Criteria:**
- Audit `/opt/idp/keda/data.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

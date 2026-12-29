# [Compliance Audit Finding] KEDA ScaledObject: arch (keda)

Internal security & reliability review raised finding **AUD-1686** for **KEDA ScaledObject: arch (keda)**.

- **Evidence path:** `/opt/idp/keda/arch.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: arch-scale`**.

**Acceptance Criteria:**
- Audit `/opt/idp/keda/arch.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

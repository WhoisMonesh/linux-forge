# [Compliance Audit Finding] KEDA ScaledObject: ha (keda)

Internal security & reliability review raised finding **AUD-3668** for **KEDA ScaledObject: ha (keda)**.

- **Evidence path:** `/opt/idp/keda/ha.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: ha-scale`**.

**Acceptance Criteria:**
- Audit `/opt/idp/keda/ha.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

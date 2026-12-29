# [Compliance Audit Finding] KEDA ScaledObject: hook (keda)

Internal security & reliability review raised finding **AUD-5462** for **KEDA ScaledObject: hook (keda)**.

- **Evidence path:** `/opt/idp/keda/hook.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: hook-scale`**.

**Acceptance Criteria:**
- Audit `/opt/idp/keda/hook.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

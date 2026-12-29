# [Compliance Audit Finding] KEDA ScaledObject: cache (keda)

Internal security & reliability review raised finding **AUD-1633** for **KEDA ScaledObject: cache (keda)**.

- **Evidence path:** `/opt/idp/keda/cache.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: cache-scale`**.

**Acceptance Criteria:**
- Audit `/opt/idp/keda/cache.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

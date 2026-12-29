# [Compliance Audit Finding] APISIX Upstream Spec: auto (apisix)

Internal security & reliability review raised finding **AUD-1383** for **APISIX Upstream Spec: auto (apisix)**.

- **Evidence path:** `/etc/apisix/upstreams/auto.yaml`
- **Control requirement:** Configuration must explicitly enforce **`id: auto-up`**.

**Acceptance Criteria:**
- Audit `/etc/apisix/upstreams/auto.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

# [Compliance Audit Finding] APISIX Upstream Spec: auth (apisix)

Internal security & reliability review raised finding **AUD-3496** for **APISIX Upstream Spec: auth (apisix)**.

- **Evidence path:** `/etc/apisix/upstreams/auth.yaml`
- **Control requirement:** Configuration must explicitly enforce **`id: auth-up`**.

**Acceptance Criteria:**
- Audit `/etc/apisix/upstreams/auth.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

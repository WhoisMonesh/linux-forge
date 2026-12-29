# [Compliance Audit Finding] APISIX Upstream Spec: geo (apisix)

Internal security & reliability review raised finding **AUD-7684** for **APISIX Upstream Spec: geo (apisix)**.

- **Evidence path:** `/etc/apisix/upstreams/geo.yaml`
- **Control requirement:** Configuration must explicitly enforce **`id: geo-up`**.

**Acceptance Criteria:**
- Audit `/etc/apisix/upstreams/geo.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

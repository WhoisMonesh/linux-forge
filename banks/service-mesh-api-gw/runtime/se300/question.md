# [Compliance Audit Finding] APISIX Upstream Spec: img (apisix)

Internal security & reliability review raised finding **AUD-7338** for **APISIX Upstream Spec: img (apisix)**.

- **Evidence path:** `/etc/apisix/upstreams/img.yaml`
- **Control requirement:** Configuration must explicitly enforce **`id: img-up`**.

**Acceptance Criteria:**
- Audit `/etc/apisix/upstreams/img.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

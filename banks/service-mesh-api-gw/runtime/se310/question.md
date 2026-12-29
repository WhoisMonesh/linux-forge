# [Compliance Audit Finding] APISIX Upstream Spec: meta (apisix)

Internal security & reliability review raised finding **AUD-5813** for **APISIX Upstream Spec: meta (apisix)**.

- **Evidence path:** `/etc/apisix/upstreams/meta.yaml`
- **Control requirement:** Configuration must explicitly enforce **`id: meta-up`**.

**Acceptance Criteria:**
- Audit `/etc/apisix/upstreams/meta.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

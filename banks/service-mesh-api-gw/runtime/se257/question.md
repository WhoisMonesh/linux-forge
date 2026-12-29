# [Compliance Audit Finding] APISIX Upstream Spec: bak (apisix)

Internal security & reliability review raised finding **AUD-2314** for **APISIX Upstream Spec: bak (apisix)**.

- **Evidence path:** `/etc/apisix/upstreams/bak.yaml`
- **Control requirement:** Configuration must explicitly enforce **`id: bak-up`**.

**Acceptance Criteria:**
- Audit `/etc/apisix/upstreams/bak.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

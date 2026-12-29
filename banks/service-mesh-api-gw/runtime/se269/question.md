# [Compliance Audit Finding] APISIX Upstream Spec: ci (apisix)

Internal security & reliability review raised finding **AUD-4961** for **APISIX Upstream Spec: ci (apisix)**.

- **Evidence path:** `/etc/apisix/upstreams/ci.yaml`
- **Control requirement:** Configuration must explicitly enforce **`id: ci-up`**.

**Acceptance Criteria:**
- Audit `/etc/apisix/upstreams/ci.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

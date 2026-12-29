# [Compliance Audit Finding] APISIX Upstream Spec: docs (apisix)

Internal security & reliability review raised finding **AUD-2981** for **APISIX Upstream Spec: docs (apisix)**.

- **Evidence path:** `/etc/apisix/upstreams/docs.yaml`
- **Control requirement:** Configuration must explicitly enforce **`id: docs-up`**.

**Acceptance Criteria:**
- Audit `/etc/apisix/upstreams/docs.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

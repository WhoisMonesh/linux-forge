# [Compliance Audit Finding] APISIX Upstream Spec: flow (apisix)

Internal security & reliability review raised finding **AUD-9059** for **APISIX Upstream Spec: flow (apisix)**.

- **Evidence path:** `/etc/apisix/upstreams/flow.yaml`
- **Control requirement:** Configuration must explicitly enforce **`id: flow-up`**.

**Acceptance Criteria:**
- Audit `/etc/apisix/upstreams/flow.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

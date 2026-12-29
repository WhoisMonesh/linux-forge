# [Compliance Audit Finding] APISIX Upstream Spec: exp (apisix)

Internal security & reliability review raised finding **AUD-7566** for **APISIX Upstream Spec: exp (apisix)**.

- **Evidence path:** `/etc/apisix/upstreams/exp.yaml`
- **Control requirement:** Configuration must explicitly enforce **`id: exp-up`**.

**Acceptance Criteria:**
- Audit `/etc/apisix/upstreams/exp.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

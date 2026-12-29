# [Compliance Audit Finding] APISIX Upstream Spec: cms (apisix)

Internal security & reliability review raised finding **AUD-2468** for **APISIX Upstream Spec: cms (apisix)**.

- **Evidence path:** `/etc/apisix/upstreams/cms.yaml`
- **Control requirement:** Configuration must explicitly enforce **`id: cms-up`**.

**Acceptance Criteria:**
- Audit `/etc/apisix/upstreams/cms.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

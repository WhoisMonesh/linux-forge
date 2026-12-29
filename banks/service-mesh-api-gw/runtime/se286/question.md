# [Compliance Audit Finding] APISIX Upstream Spec: flag (apisix)

Internal security & reliability review raised finding **AUD-7994** for **APISIX Upstream Spec: flag (apisix)**.

- **Evidence path:** `/etc/apisix/upstreams/flag.yaml`
- **Control requirement:** Configuration must explicitly enforce **`id: flag-up`**.

**Acceptance Criteria:**
- Audit `/etc/apisix/upstreams/flag.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

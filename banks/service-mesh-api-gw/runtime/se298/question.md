# [Compliance Audit Finding] APISIX Upstream Spec: iam (apisix)

Internal security & reliability review raised finding **AUD-9254** for **APISIX Upstream Spec: iam (apisix)**.

- **Evidence path:** `/etc/apisix/upstreams/iam.yaml`
- **Control requirement:** Configuration must explicitly enforce **`id: iam-up`**.

**Acceptance Criteria:**
- Audit `/etc/apisix/upstreams/iam.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

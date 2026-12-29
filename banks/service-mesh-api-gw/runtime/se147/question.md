# [Compliance Audit Finding] Envoy Cluster Config: cms (envoy)

Internal security & reliability review raised finding **AUD-7923** for **Envoy Cluster Config: cms (envoy)**.

- **Evidence path:** `/etc/envoy/clusters/cms.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: cms_cluster`**.

**Acceptance Criteria:**
- Audit `/etc/envoy/clusters/cms.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

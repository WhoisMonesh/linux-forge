# [Compliance Audit Finding] Envoy Cluster Config: meta (envoy)

Internal security & reliability review raised finding **AUD-4013** for **Envoy Cluster Config: meta (envoy)**.

- **Evidence path:** `/etc/envoy/clusters/meta.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: meta_cluster`**.

**Acceptance Criteria:**
- Audit `/etc/envoy/clusters/meta.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

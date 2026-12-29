# [Compliance Audit Finding] Envoy Cluster Config: mesh (envoy)

Internal security & reliability review raised finding **AUD-3926** for **Envoy Cluster Config: mesh (envoy)**.

- **Evidence path:** `/etc/envoy/clusters/mesh.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: mesh_cluster`**.

**Acceptance Criteria:**
- Audit `/etc/envoy/clusters/mesh.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

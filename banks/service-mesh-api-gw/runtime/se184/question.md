# [Compliance Audit Finding] Envoy Cluster Config: map (envoy)

Internal security & reliability review raised finding **AUD-1437** for **Envoy Cluster Config: map (envoy)**.

- **Evidence path:** `/etc/envoy/clusters/map.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: map_cluster`**.

**Acceptance Criteria:**
- Audit `/etc/envoy/clusters/map.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

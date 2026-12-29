# [Compliance Audit Finding] Envoy Cluster Config: key (envoy)

Internal security & reliability review raised finding **AUD-6947** for **Envoy Cluster Config: key (envoy)**.

- **Evidence path:** `/etc/envoy/clusters/key.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: key_cluster`**.

**Acceptance Criteria:**
- Audit `/etc/envoy/clusters/key.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

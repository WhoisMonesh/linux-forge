# [Compliance Audit Finding] Envoy Cluster Config: batch (envoy)

Internal security & reliability review raised finding **AUD-1301** for **Envoy Cluster Config: batch (envoy)**.

- **Evidence path:** `/etc/envoy/clusters/batch.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: batch_cluster`**.

**Acceptance Criteria:**
- Audit `/etc/envoy/clusters/batch.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

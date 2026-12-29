# [Compliance Audit Finding] Envoy Cluster Config: exp (envoy)

Internal security & reliability review raised finding **AUD-8885** for **Envoy Cluster Config: exp (envoy)**.

- **Evidence path:** `/etc/envoy/clusters/exp.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: exp_cluster`**.

**Acceptance Criteria:**
- Audit `/etc/envoy/clusters/exp.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

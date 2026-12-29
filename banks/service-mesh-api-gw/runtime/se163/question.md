# [Compliance Audit Finding] Envoy Cluster Config: flow (envoy)

Internal security & reliability review raised finding **AUD-4520** for **Envoy Cluster Config: flow (envoy)**.

- **Evidence path:** `/etc/envoy/clusters/flow.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: flow_cluster`**.

**Acceptance Criteria:**
- Audit `/etc/envoy/clusters/flow.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

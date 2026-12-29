# [Compliance Audit Finding] Envoy Cluster Config: kiosk (envoy)

Internal security & reliability review raised finding **AUD-4337** for **Envoy Cluster Config: kiosk (envoy)**.

- **Evidence path:** `/etc/envoy/clusters/kiosk.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: kiosk_cluster`**.

**Acceptance Criteria:**
- Audit `/etc/envoy/clusters/kiosk.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

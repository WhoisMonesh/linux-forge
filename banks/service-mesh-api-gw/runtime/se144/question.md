# [Compliance Audit Finding] Envoy Cluster Config: chat (envoy)

Internal security & reliability review raised finding **AUD-7431** for **Envoy Cluster Config: chat (envoy)**.

- **Evidence path:** `/etc/envoy/clusters/chat.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: chat_cluster`**.

**Acceptance Criteria:**
- Audit `/etc/envoy/clusters/chat.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

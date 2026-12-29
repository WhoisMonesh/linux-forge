# [Compliance Audit Finding] K8s ConfigMap: env-cfg

Internal security & reliability review raised finding **AUD-3200** for **K8s ConfigMap: env-cfg**.

- **Evidence path:** `/opt/k8s/configmap-env-cfg.yaml`
- **Control requirement:** Configuration must explicitly enforce **`kind: ConfigMap`**.

**Acceptance Criteria:**
- Audit `/opt/k8s/configmap-env-cfg.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

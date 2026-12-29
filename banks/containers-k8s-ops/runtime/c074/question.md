# [Compliance Audit Finding] K8s NetworkPolicy: allow-web

Internal security & reliability review raised finding **AUD-6847** for **K8s NetworkPolicy: allow-web**.

- **Evidence path:** `/opt/k8s/networkpolicy-allow-web.yaml`
- **Control requirement:** Configuration must explicitly enforce **`kind: NetworkPolicy`**.

**Acceptance Criteria:**
- Audit `/opt/k8s/networkpolicy-allow-web.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

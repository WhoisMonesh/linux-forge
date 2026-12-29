# [Compliance Audit Finding] Prometheus Alert Rule: OOMKillDetected

Internal security & reliability review raised finding **AUD-7785** for **Prometheus Alert Rule: OOMKillDetected**.

- **Evidence path:** `/opt/prometheus/alerts/OOMKillDetected.yml`
- **Control requirement:** Configuration must explicitly enforce **`alert: OOMKillDetected`**.

**Acceptance Criteria:**
- Audit `/opt/prometheus/alerts/OOMKillDetected.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

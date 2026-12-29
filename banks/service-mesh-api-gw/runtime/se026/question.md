# [Compliance Audit Finding] Istio VirtualService: cron (istio)

Internal security & reliability review raised finding **AUD-1207** for **Istio VirtualService: cron (istio)**.

- **Evidence path:** `/opt/mesh/istio/vs-cron.yaml`
- **Control requirement:** Configuration must explicitly enforce **`cron.svc.cluster.local`**.

**Acceptance Criteria:**
- Audit `/opt/mesh/istio/vs-cron.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

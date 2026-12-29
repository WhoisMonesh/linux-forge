# [Compliance Audit Finding] K8s Job: db-migrate

Internal security & reliability review raised finding **AUD-4426** for **K8s Job: db-migrate**.

- **Evidence path:** `/opt/k8s/job-db-migrate.yaml`
- **Control requirement:** Configuration must explicitly enforce **`kind: Job`**.

**Acceptance Criteria:**
- Audit `/opt/k8s/job-db-migrate.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

# [Compliance Audit Finding] Trivy Security Gate Config for crown

Internal security & reliability review raised finding **AUD-4812** for **Trivy Security Gate Config for crown**.

- **Evidence path:** `/opt/gitops/trivy/crown.yaml`
- **Control requirement:** Configuration must explicitly enforce **`scan target: crown`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/trivy/crown.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

# [Compliance Audit Finding] Trivy Security Gate Config for kernel

Internal security & reliability review raised finding **AUD-8989** for **Trivy Security Gate Config for kernel**.

- **Evidence path:** `/opt/gitops/trivy/kernel.yaml`
- **Control requirement:** Configuration must explicitly enforce **`scan target: kernel`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/trivy/kernel.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

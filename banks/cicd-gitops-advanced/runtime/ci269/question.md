# [SEV-2 Alert] Trivy Security Gate Config for frost

Automated health checks flagged **Trivy Security Gate Config for frost** (`CI269`) after a routine config audit.

- **Affected file:** `/opt/gitops/trivy/frost.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`scan target: frost`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/trivy/frost.yaml` and remediate the faulty directive so **`scan target: frost`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

# [SEV-2 Alert] Trivy Security Gate Config for legacy

Automated health checks flagged **Trivy Security Gate Config for legacy** (`CI283`) after a routine config audit.

- **Affected file:** `/opt/gitops/trivy/legacy.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`scan target: legacy`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/trivy/legacy.yaml` and remediate the faulty directive so **`scan target: legacy`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

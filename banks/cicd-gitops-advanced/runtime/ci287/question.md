# [SEV-2 Alert] Trivy Security Gate Config for meadow

Automated health checks flagged **Trivy Security Gate Config for meadow** (`CI287`) after a routine config audit.

- **Affected file:** `/opt/gitops/trivy/meadow.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`scan target: meadow`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/trivy/meadow.yaml` and remediate the faulty directive so **`scan target: meadow`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

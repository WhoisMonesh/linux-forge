# [SEV-2 Alert] Trivy Security Gate Config for core

Automated health checks flagged **Trivy Security Gate Config for core** (`CI259`) after a routine config audit.

- **Affected file:** `/opt/gitops/trivy/core.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`scan target: core`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/trivy/core.yaml` and remediate the faulty directive so **`scan target: core`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

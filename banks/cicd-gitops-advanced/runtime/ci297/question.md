# [SEV-2 Alert] Trivy Security Gate Config for orbit

Automated health checks flagged **Trivy Security Gate Config for orbit** (`CI297`) after a routine config audit.

- **Affected file:** `/opt/gitops/trivy/orbit.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`scan target: orbit`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/trivy/orbit.yaml` and remediate the faulty directive so **`scan target: orbit`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

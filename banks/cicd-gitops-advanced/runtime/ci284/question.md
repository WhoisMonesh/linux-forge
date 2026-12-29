# [SEV-2 Alert] Trivy Security Gate Config for lens

Automated health checks flagged **Trivy Security Gate Config for lens** (`CI284`) after a routine config audit.

- **Affected file:** `/opt/gitops/trivy/lens.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`scan target: lens`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/trivy/lens.yaml` and remediate the faulty directive so **`scan target: lens`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

# [SEV-2 Alert] Trivy Security Gate Config for apex

Automated health checks flagged **Trivy Security Gate Config for apex** (`CI249`) after a routine config audit.

- **Affected file:** `/opt/gitops/trivy/apex.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`scan target: apex`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/trivy/apex.yaml` and remediate the faulty directive so **`scan target: apex`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

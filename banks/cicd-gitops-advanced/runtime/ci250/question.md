# [SEV-2 Alert] Trivy Security Gate Config for atlas

Automated health checks flagged **Trivy Security Gate Config for atlas** (`CI250`) after a routine config audit.

- **Affected file:** `/opt/gitops/trivy/atlas.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`scan target: atlas`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/trivy/atlas.yaml` and remediate the faulty directive so **`scan target: atlas`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

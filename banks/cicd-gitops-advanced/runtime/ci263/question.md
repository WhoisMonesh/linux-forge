# [SEV-2 Alert] Trivy Security Gate Config for edge

Automated health checks flagged **Trivy Security Gate Config for edge** (`CI263`) after a routine config audit.

- **Affected file:** `/opt/gitops/trivy/edge.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`scan target: edge`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/trivy/edge.yaml` and remediate the faulty directive so **`scan target: edge`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

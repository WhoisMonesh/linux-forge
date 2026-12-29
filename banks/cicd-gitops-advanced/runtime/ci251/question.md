# [SEV-2 Alert] Trivy Security Gate Config for beacon

Automated health checks flagged **Trivy Security Gate Config for beacon** (`CI251`) after a routine config audit.

- **Affected file:** `/opt/gitops/trivy/beacon.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`scan target: beacon`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/trivy/beacon.yaml` and remediate the faulty directive so **`scan target: beacon`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

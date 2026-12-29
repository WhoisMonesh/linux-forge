# [SEV-2 Alert] Trivy Security Gate Config for bridge

Automated health checks flagged **Trivy Security Gate Config for bridge** (`CI252`) after a routine config audit.

- **Affected file:** `/opt/gitops/trivy/bridge.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`scan target: bridge`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/trivy/bridge.yaml` and remediate the faulty directive so **`scan target: bridge`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

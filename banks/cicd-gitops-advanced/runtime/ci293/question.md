# [SEV-2 Alert] Trivy Security Gate Config for node

Automated health checks flagged **Trivy Security Gate Config for node** (`CI293`) after a routine config audit.

- **Affected file:** `/opt/gitops/trivy/node.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`scan target: node`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/trivy/node.yaml` and remediate the faulty directive so **`scan target: node`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

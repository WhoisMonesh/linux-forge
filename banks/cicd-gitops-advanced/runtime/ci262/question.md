# [SEV-2 Alert] Trivy Security Gate Config for echo

Automated health checks flagged **Trivy Security Gate Config for echo** (`CI262`) after a routine config audit.

- **Affected file:** `/opt/gitops/trivy/echo.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`scan target: echo`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/trivy/echo.yaml` and remediate the faulty directive so **`scan target: echo`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

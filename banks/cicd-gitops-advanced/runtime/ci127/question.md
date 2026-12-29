# [SEV-2 Alert] Argo CD Application CR for theta

Automated health checks flagged **Argo CD Application CR for theta** (`CI127`) after a routine config audit.

- **Affected file:** `/opt/gitops/argocd/theta.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: theta`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/argocd/theta.yaml` and remediate the faulty directive so **`name: theta`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

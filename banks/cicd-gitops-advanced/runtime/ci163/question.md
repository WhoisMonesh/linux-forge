# [SEV-2 Alert] Argo CD Application CR for legacy

Automated health checks flagged **Argo CD Application CR for legacy** (`CI163`) after a routine config audit.

- **Affected file:** `/opt/gitops/argocd/legacy.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: legacy`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/argocd/legacy.yaml` and remediate the faulty directive so **`name: legacy`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

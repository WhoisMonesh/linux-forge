# [SEV-2 Alert] Argo CD Application CR for cloud

Automated health checks flagged **Argo CD Application CR for cloud** (`CI136`) after a routine config audit.

- **Affected file:** `/opt/gitops/argocd/cloud.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: cloud`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/argocd/cloud.yaml` and remediate the faulty directive so **`name: cloud`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

# [SEV-2 Alert] Argo CD Application CR for alpha

Automated health checks flagged **Argo CD Application CR for alpha** (`CI121`) after a routine config audit.

- **Affected file:** `/opt/gitops/argocd/alpha.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: alpha`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/argocd/alpha.yaml` and remediate the faulty directive so **`name: alpha`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

# [SEV-2 Alert] Argo CD Application CR for cipher

Automated health checks flagged **Argo CD Application CR for cipher** (`CI135`) after a routine config audit.

- **Affected file:** `/opt/gitops/argocd/cipher.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: cipher`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/argocd/cipher.yaml` and remediate the faulty directive so **`name: cipher`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

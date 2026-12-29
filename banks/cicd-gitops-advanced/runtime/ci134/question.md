# [SEV-2 Alert] Argo CD Application CR for cedar

Automated health checks flagged **Argo CD Application CR for cedar** (`CI134`) after a routine config audit.

- **Affected file:** `/opt/gitops/argocd/cedar.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: cedar`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/argocd/cedar.yaml` and remediate the faulty directive so **`name: cedar`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

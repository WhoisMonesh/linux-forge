# [SEV-2 Alert] Argo CD Application CR for cobalt

Automated health checks flagged **Argo CD Application CR for cobalt** (`CI137`) after a routine config audit.

- **Affected file:** `/opt/gitops/argocd/cobalt.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: cobalt`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/argocd/cobalt.yaml` and remediate the faulty directive so **`name: cobalt`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

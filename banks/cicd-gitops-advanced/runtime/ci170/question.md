# [SEV-2 Alert] Argo CD Application CR for meteor

Automated health checks flagged **Argo CD Application CR for meteor** (`CI170`) after a routine config audit.

- **Affected file:** `/opt/gitops/argocd/meteor.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: meteor`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/argocd/meteor.yaml` and remediate the faulty directive so **`name: meteor`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

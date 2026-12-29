# [SEV-2 Alert] Argo CD Application CR for kernel

Automated health checks flagged **Argo CD Application CR for kernel** (`CI159`) after a routine config audit.

- **Affected file:** `/opt/gitops/argocd/kernel.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: kernel`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/argocd/kernel.yaml` and remediate the faulty directive so **`name: kernel`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

# [SEV-2 Alert] Argo CD Application CR for comet

Automated health checks flagged **Argo CD Application CR for comet** (`CI138`) after a routine config audit.

- **Affected file:** `/opt/gitops/argocd/comet.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: comet`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/argocd/comet.yaml` and remediate the faulty directive so **`name: comet`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

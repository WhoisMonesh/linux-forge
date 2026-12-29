# [SEV-2 Alert] Argo CD Application CR for bridge

Automated health checks flagged **Argo CD Application CR for bridge** (`CI132`) after a routine config audit.

- **Affected file:** `/opt/gitops/argocd/bridge.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: bridge`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/argocd/bridge.yaml` and remediate the faulty directive so **`name: bridge`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

# [SEV-2 Alert] Argo CD Application CR for fiber

Automated health checks flagged **Argo CD Application CR for fiber** (`CI146`) after a routine config audit.

- **Affected file:** `/opt/gitops/argocd/fiber.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: fiber`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/argocd/fiber.yaml` and remediate the faulty directive so **`name: fiber`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

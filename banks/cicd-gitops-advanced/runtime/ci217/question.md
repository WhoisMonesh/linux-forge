# [SEV-2 Alert] Flux Kustomization CR for jade

Automated health checks flagged **Flux Kustomization CR for jade** (`CI217`) after a routine config audit.

- **Affected file:** `/opt/gitops/flux/jade.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: jade`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/flux/jade.yaml` and remediate the faulty directive so **`name: jade`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

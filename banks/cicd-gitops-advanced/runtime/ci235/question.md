# [SEV-2 Alert] Flux Kustomization CR for oasis

Automated health checks flagged **Flux Kustomization CR for oasis** (`CI235`) after a routine config audit.

- **Affected file:** `/opt/gitops/flux/oasis.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: oasis`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/flux/oasis.yaml` and remediate the faulty directive so **`name: oasis`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

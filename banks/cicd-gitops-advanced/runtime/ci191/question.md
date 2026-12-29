# [SEV-2 Alert] Flux Kustomization CR for beacon

Automated health checks flagged **Flux Kustomization CR for beacon** (`CI191`) after a routine config audit.

- **Affected file:** `/opt/gitops/flux/beacon.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: beacon`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/flux/beacon.yaml` and remediate the faulty directive so **`name: beacon`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

# [SEV-2 Alert] Flux Kustomization CR for edge

Automated health checks flagged **Flux Kustomization CR for edge** (`CI203`) after a routine config audit.

- **Affected file:** `/opt/gitops/flux/edge.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: edge`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/flux/edge.yaml` and remediate the faulty directive so **`name: edge`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

# [SEV-2 Alert] Flux Kustomization CR for onyx

Automated health checks flagged **Flux Kustomization CR for onyx** (`CI236`) after a routine config audit.

- **Affected file:** `/opt/gitops/flux/onyx.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: onyx`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/flux/onyx.yaml` and remediate the faulty directive so **`name: onyx`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

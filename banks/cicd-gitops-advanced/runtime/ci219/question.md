# [SEV-2 Alert] Flux Kustomization CR for kernel

Automated health checks flagged **Flux Kustomization CR for kernel** (`CI219`) after a routine config audit.

- **Affected file:** `/opt/gitops/flux/kernel.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: kernel`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/flux/kernel.yaml` and remediate the faulty directive so **`name: kernel`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

# [SEV-2 Alert] Flux Kustomization CR for lattice

Automated health checks flagged **Flux Kustomization CR for lattice** (`CI222`) after a routine config audit.

- **Affected file:** `/opt/gitops/flux/lattice.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: lattice`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/flux/lattice.yaml` and remediate the faulty directive so **`name: lattice`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

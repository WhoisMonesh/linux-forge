# [SEV-2 Alert] Flux Kustomization CR for nexus

Automated health checks flagged **Flux Kustomization CR for nexus** (`CI231`) after a routine config audit.

- **Affected file:** `/opt/gitops/flux/nexus.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: nexus`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/flux/nexus.yaml` and remediate the faulty directive so **`name: nexus`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

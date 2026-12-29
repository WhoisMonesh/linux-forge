# [On-Call Handoff] Flux Kustomization CR for orbit

Previous on-call escalated **Flux Kustomization CR for orbit** (`CI237`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/gitops/flux/orbit.yaml`
- **Goal:** Ensure **`name: orbit`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/gitops/flux/orbit.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

# [On-Call Handoff] Flux Kustomization CR for cedar

Previous on-call escalated **Flux Kustomization CR for cedar** (`CI194`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/gitops/flux/cedar.yaml`
- **Goal:** Ensure **`name: cedar`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/gitops/flux/cedar.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

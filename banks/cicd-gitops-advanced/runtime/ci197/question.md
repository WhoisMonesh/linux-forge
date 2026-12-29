# [On-Call Handoff] Flux Kustomization CR for cobalt

Previous on-call escalated **Flux Kustomization CR for cobalt** (`CI197`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/gitops/flux/cobalt.yaml`
- **Goal:** Ensure **`name: cobalt`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/gitops/flux/cobalt.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

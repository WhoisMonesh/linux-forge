# [On-Call Handoff] Flux Kustomization CR for carbon

Previous on-call escalated **Flux Kustomization CR for carbon** (`CI193`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/gitops/flux/carbon.yaml`
- **Goal:** Ensure **`name: carbon`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/gitops/flux/carbon.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

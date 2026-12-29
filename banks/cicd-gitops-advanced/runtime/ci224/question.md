# [On-Call Handoff] Flux Kustomization CR for lens

Previous on-call escalated **Flux Kustomization CR for lens** (`CI224`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/gitops/flux/lens.yaml`
- **Goal:** Ensure **`name: lens`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/gitops/flux/lens.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

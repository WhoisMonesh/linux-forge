# [On-Call Handoff] Flux Kustomization CR for granite

Previous on-call escalated **Flux Kustomization CR for granite** (`CI212`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/gitops/flux/granite.yaml`
- **Goal:** Ensure **`name: granite`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/gitops/flux/granite.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

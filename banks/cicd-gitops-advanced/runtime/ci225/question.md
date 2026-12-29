# [On-Call Handoff] Flux Kustomization CR for lunar

Previous on-call escalated **Flux Kustomization CR for lunar** (`CI225`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/gitops/flux/lunar.yaml`
- **Goal:** Ensure **`name: lunar`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/gitops/flux/lunar.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

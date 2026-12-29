# [On-Call Handoff] Flux Kustomization CR for lantern

Previous on-call escalated **Flux Kustomization CR for lantern** (`CI221`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/gitops/flux/lantern.yaml`
- **Goal:** Ensure **`name: lantern`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/gitops/flux/lantern.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

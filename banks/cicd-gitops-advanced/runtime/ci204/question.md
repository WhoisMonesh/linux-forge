# [On-Call Handoff] Flux Kustomization CR for ember

Previous on-call escalated **Flux Kustomization CR for ember** (`CI204`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/gitops/flux/ember.yaml`
- **Goal:** Ensure **`name: ember`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/gitops/flux/ember.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

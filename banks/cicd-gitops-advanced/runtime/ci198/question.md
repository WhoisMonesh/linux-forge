# [On-Call Handoff] Flux Kustomization CR for comet

Previous on-call escalated **Flux Kustomization CR for comet** (`CI198`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/gitops/flux/comet.yaml`
- **Goal:** Ensure **`name: comet`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/gitops/flux/comet.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

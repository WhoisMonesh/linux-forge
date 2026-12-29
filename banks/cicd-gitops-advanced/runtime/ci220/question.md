# [On-Call Handoff] Flux Kustomization CR for kite

Previous on-call escalated **Flux Kustomization CR for kite** (`CI220`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/gitops/flux/kite.yaml`
- **Goal:** Ensure **`name: kite`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/gitops/flux/kite.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

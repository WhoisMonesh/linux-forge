# [On-Call Handoff] Flux Kustomization CR for nimbus

Previous on-call escalated **Flux Kustomization CR for nimbus** (`CI232`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/gitops/flux/nimbus.yaml`
- **Goal:** Ensure **`name: nimbus`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/gitops/flux/nimbus.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

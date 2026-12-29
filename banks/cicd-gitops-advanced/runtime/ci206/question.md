# [On-Call Handoff] Flux Kustomization CR for fiber

Previous on-call escalated **Flux Kustomization CR for fiber** (`CI206`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/gitops/flux/fiber.yaml`
- **Goal:** Ensure **`name: fiber`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/gitops/flux/fiber.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

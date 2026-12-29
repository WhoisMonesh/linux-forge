# [On-Call Handoff] Trivy Security Gate Config for oasis

Previous on-call escalated **Trivy Security Gate Config for oasis** (`CI295`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/gitops/trivy/oasis.yaml`
- **Goal:** Ensure **`scan target: oasis`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/gitops/trivy/oasis.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

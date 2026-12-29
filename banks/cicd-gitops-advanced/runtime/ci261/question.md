# [On-Call Handoff] Trivy Security Gate Config for drift

Previous on-call escalated **Trivy Security Gate Config for drift** (`CI261`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/gitops/trivy/drift.yaml`
- **Goal:** Ensure **`scan target: drift`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/gitops/trivy/drift.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

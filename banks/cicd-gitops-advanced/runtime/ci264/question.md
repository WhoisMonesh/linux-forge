# [On-Call Handoff] Trivy Security Gate Config for ember

Previous on-call escalated **Trivy Security Gate Config for ember** (`CI264`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/gitops/trivy/ember.yaml`
- **Goal:** Ensure **`scan target: ember`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/gitops/trivy/ember.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

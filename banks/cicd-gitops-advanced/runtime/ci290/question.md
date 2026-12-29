# [On-Call Handoff] Trivy Security Gate Config for meteor

Previous on-call escalated **Trivy Security Gate Config for meteor** (`CI290`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/gitops/trivy/meteor.yaml`
- **Goal:** Ensure **`scan target: meteor`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/gitops/trivy/meteor.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

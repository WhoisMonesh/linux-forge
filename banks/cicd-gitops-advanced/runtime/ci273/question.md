# [On-Call Handoff] Trivy Security Gate Config for harbor

Previous on-call escalated **Trivy Security Gate Config for harbor** (`CI273`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/gitops/trivy/harbor.yaml`
- **Goal:** Ensure **`scan target: harbor`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/gitops/trivy/harbor.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

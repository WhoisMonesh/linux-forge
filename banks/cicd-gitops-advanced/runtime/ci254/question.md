# [On-Call Handoff] Trivy Security Gate Config for cedar

Previous on-call escalated **Trivy Security Gate Config for cedar** (`CI254`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/gitops/trivy/cedar.yaml`
- **Goal:** Ensure **`scan target: cedar`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/gitops/trivy/cedar.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

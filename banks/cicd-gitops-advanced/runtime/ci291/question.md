# [On-Call Handoff] Trivy Security Gate Config for nexus

Previous on-call escalated **Trivy Security Gate Config for nexus** (`CI291`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/gitops/trivy/nexus.yaml`
- **Goal:** Ensure **`scan target: nexus`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/gitops/trivy/nexus.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

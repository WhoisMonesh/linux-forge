# [On-Call Handoff] Argo CD Application CR for orbit

Previous on-call escalated **Argo CD Application CR for orbit** (`CI177`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/gitops/argocd/orbit.yaml`
- **Goal:** Ensure **`name: orbit`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/gitops/argocd/orbit.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

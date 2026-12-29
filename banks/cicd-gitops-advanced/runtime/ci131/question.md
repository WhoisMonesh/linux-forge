# [On-Call Handoff] Argo CD Application CR for beacon

Previous on-call escalated **Argo CD Application CR for beacon** (`CI131`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/gitops/argocd/beacon.yaml`
- **Goal:** Ensure **`name: beacon`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/gitops/argocd/beacon.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

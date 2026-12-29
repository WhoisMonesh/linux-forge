# [On-Call Handoff] Argo CD Application CR for lantern

Previous on-call escalated **Argo CD Application CR for lantern** (`CI161`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/gitops/argocd/lantern.yaml`
- **Goal:** Ensure **`name: lantern`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/gitops/argocd/lantern.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

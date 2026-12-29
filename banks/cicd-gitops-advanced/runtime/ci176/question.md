# [On-Call Handoff] Argo CD Application CR for onyx

Previous on-call escalated **Argo CD Application CR for onyx** (`CI176`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/gitops/argocd/onyx.yaml`
- **Goal:** Ensure **`name: onyx`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/gitops/argocd/onyx.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

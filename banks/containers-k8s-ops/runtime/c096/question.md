# [On-Call Handoff] Helm Chart Metadata: argocd-chart

Previous on-call escalated **Helm Chart Metadata: argocd-chart** (`C096`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/helm/argocd-chart/Chart.yaml`
- **Goal:** Ensure **`name: argocd-chart`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/helm/argocd-chart/Chart.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

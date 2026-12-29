# [On-Call Handoff] Helm Chart Metadata: web-chart

Previous on-call escalated **Helm Chart Metadata: web-chart** (`C082`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/helm/web-chart/Chart.yaml`
- **Goal:** Ensure **`name: web-chart`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/helm/web-chart/Chart.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

# [On-Call Handoff] Helm Chart Metadata: tracing-chart

Previous on-call escalated **Helm Chart Metadata: tracing-chart** (`C088`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/helm/tracing-chart/Chart.yaml`
- **Goal:** Ensure **`name: tracing-chart`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/helm/tracing-chart/Chart.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

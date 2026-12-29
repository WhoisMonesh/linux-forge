# [SEV-2 Alert] Helm Chart Metadata: harbor-chart

Automated health checks flagged **Helm Chart Metadata: harbor-chart** (`C097`) after a routine config audit.

- **Affected file:** `/opt/helm/harbor-chart/Chart.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: harbor-chart`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/helm/harbor-chart/Chart.yaml` and remediate the faulty directive so **`name: harbor-chart`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

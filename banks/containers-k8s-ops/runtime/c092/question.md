# [SEV-2 Alert] Helm Chart Metadata: postgres-chart

Automated health checks flagged **Helm Chart Metadata: postgres-chart** (`C092`) after a routine config audit.

- **Affected file:** `/opt/helm/postgres-chart/Chart.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: postgres-chart`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/helm/postgres-chart/Chart.yaml` and remediate the faulty directive so **`name: postgres-chart`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

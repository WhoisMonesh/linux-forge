# [SEV-2 Alert] Helm Chart Metadata: minio-chart

Automated health checks flagged **Helm Chart Metadata: minio-chart** (`C094`) after a routine config audit.

- **Affected file:** `/opt/helm/minio-chart/Chart.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: minio-chart`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/helm/minio-chart/Chart.yaml` and remediate the faulty directive so **`name: minio-chart`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

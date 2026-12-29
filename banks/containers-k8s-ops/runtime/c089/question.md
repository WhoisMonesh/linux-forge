# [SEV-2 Alert] Helm Chart Metadata: vault-chart

Automated health checks flagged **Helm Chart Metadata: vault-chart** (`C089`) after a routine config audit.

- **Affected file:** `/opt/helm/vault-chart/Chart.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: vault-chart`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/helm/vault-chart/Chart.yaml` and remediate the faulty directive so **`name: vault-chart`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

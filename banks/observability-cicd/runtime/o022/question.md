# [SEV-2 Alert] Prometheus Alert Rule: BackupFailed

Automated health checks flagged **Prometheus Alert Rule: BackupFailed** (`O022`) after a routine config audit.

- **Affected file:** `/opt/prometheus/alerts/BackupFailed.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`alert: BackupFailed`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/prometheus/alerts/BackupFailed.yml` and remediate the faulty directive so **`alert: BackupFailed`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

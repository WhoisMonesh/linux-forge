# [SEV-2 Alert] Loki Log Shipper Pipeline: systemd-journal

Automated health checks flagged **Loki Log Shipper Pipeline: systemd-journal** (`O027`) after a routine config audit.

- **Affected file:** `/opt/logging/systemd-journal.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: systemd-journal`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/logging/systemd-journal.yml` and remediate the faulty directive so **`name: systemd-journal`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

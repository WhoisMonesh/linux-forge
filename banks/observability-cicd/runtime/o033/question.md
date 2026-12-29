# [SEV-2 Alert] Loki Log Shipper Pipeline: app-json

Automated health checks flagged **Loki Log Shipper Pipeline: app-json** (`O033`) after a routine config audit.

- **Affected file:** `/opt/logging/app-json.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: app-json`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/logging/app-json.yml` and remediate the faulty directive so **`name: app-json`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

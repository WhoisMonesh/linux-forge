# [SEV-2 Alert] Loki Log Shipper Pipeline: api-gateway

Automated health checks flagged **Loki Log Shipper Pipeline: api-gateway** (`O039`) after a routine config audit.

- **Affected file:** `/opt/logging/api-gateway.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: api-gateway`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/logging/api-gateway.yml` and remediate the faulty directive so **`name: api-gateway`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

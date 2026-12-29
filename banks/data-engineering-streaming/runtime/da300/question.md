# [SEV-2 Alert] Debezium Connector JSON: img (cdc)

Automated health checks flagged **Debezium Connector JSON: img (cdc)** (`DA300`) after a routine config audit.

- **Affected file:** `/opt/data/debezium/img.json`
- **Symptom:** Service compliance verification failed because the expected setting **`cdc-img`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/debezium/img.json` and remediate the faulty directive so **`cdc-img`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

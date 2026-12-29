# [SEV-2 Alert] Debezium Connector JSON: geo (cdc)

Automated health checks flagged **Debezium Connector JSON: geo (cdc)** (`DA290`) after a routine config audit.

- **Affected file:** `/opt/data/debezium/geo.json`
- **Symptom:** Service compliance verification failed because the expected setting **`cdc-geo`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/debezium/geo.json` and remediate the faulty directive so **`cdc-geo`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

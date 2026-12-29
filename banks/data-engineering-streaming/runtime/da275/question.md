# [SEV-2 Alert] Debezium Connector JSON: data (cdc)

Automated health checks flagged **Debezium Connector JSON: data (cdc)** (`DA275`) after a routine config audit.

- **Affected file:** `/opt/data/debezium/data.json`
- **Symptom:** Service compliance verification failed because the expected setting **`cdc-data`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/debezium/data.json` and remediate the faulty directive so **`cdc-data`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

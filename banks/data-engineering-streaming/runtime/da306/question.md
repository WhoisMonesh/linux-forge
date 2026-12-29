# [SEV-2 Alert] Debezium Connector JSON: log (cdc)

Automated health checks flagged **Debezium Connector JSON: log (cdc)** (`DA306`) after a routine config audit.

- **Affected file:** `/opt/data/debezium/log.json`
- **Symptom:** Service compliance verification failed because the expected setting **`cdc-log`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/debezium/log.json` and remediate the faulty directive so **`cdc-log`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

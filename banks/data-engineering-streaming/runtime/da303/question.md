# [SEV-2 Alert] Debezium Connector JSON: job (cdc)

Automated health checks flagged **Debezium Connector JSON: job (cdc)** (`DA303`) after a routine config audit.

- **Affected file:** `/opt/data/debezium/job.json`
- **Symptom:** Service compliance verification failed because the expected setting **`cdc-job`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/debezium/job.json` and remediate the faulty directive so **`cdc-job`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

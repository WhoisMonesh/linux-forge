# [SEV-2 Alert] Debezium Connector JSON: inv (cdc)

Automated health checks flagged **Debezium Connector JSON: inv (cdc)** (`DA302`) after a routine config audit.

- **Affected file:** `/opt/data/debezium/inv.json`
- **Symptom:** Service compliance verification failed because the expected setting **`cdc-inv`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/debezium/inv.json` and remediate the faulty directive so **`cdc-inv`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

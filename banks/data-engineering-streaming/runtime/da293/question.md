# [SEV-2 Alert] Debezium Connector JSON: grpc (cdc)

Automated health checks flagged **Debezium Connector JSON: grpc (cdc)** (`DA293`) after a routine config audit.

- **Affected file:** `/opt/data/debezium/grpc.json`
- **Symptom:** Service compliance verification failed because the expected setting **`cdc-grpc`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/debezium/grpc.json` and remediate the faulty directive so **`cdc-grpc`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

# [SEV-2 Alert] Debezium Connector JSON: git (cdc)

Automated health checks flagged **Debezium Connector JSON: git (cdc)** (`DA291`) after a routine config audit.

- **Affected file:** `/opt/data/debezium/git.json`
- **Symptom:** Service compliance verification failed because the expected setting **`cdc-git`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/debezium/git.json` and remediate the faulty directive so **`cdc-git`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

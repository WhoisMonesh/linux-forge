# [SEV-2 Alert] Debezium Connector JSON: kiosk (cdc)

Automated health checks flagged **Debezium Connector JSON: kiosk (cdc)** (`DA305`) after a routine config audit.

- **Affected file:** `/opt/data/debezium/kiosk.json`
- **Symptom:** Service compliance verification failed because the expected setting **`cdc-kiosk`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/debezium/kiosk.json` and remediate the faulty directive so **`cdc-kiosk`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

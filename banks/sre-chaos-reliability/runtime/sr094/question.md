# [SEV-2 Alert] k6 Performance Script: etl (k6)

Automated health checks flagged **k6 Performance Script: etl (k6)** (`SR094`) after a routine config audit.

- **Affected file:** `/opt/loadtest/k6/etl.js`
- **Symptom:** Service compliance verification failed because the expected setting **`http://localhost/etl`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/loadtest/k6/etl.js` and remediate the faulty directive so **`http://localhost/etl`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

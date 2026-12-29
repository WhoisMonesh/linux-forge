# [SEV-2 Alert] k6 Performance Script: auto (k6)

Automated health checks flagged **k6 Performance Script: auto (k6)** (`SR070`) after a routine config audit.

- **Affected file:** `/opt/loadtest/k6/auto.js`
- **Symptom:** Service compliance verification failed because the expected setting **`http://localhost/auto`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/loadtest/k6/auto.js` and remediate the faulty directive so **`http://localhost/auto`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

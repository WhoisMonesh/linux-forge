# [SEV-2 Alert] k6 Performance Script: idx (k6)

Automated health checks flagged **k6 Performance Script: idx (k6)** (`SR113`) after a routine config audit.

- **Affected file:** `/opt/loadtest/k6/idx.js`
- **Symptom:** Service compliance verification failed because the expected setting **`http://localhost/idx`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/loadtest/k6/idx.js` and remediate the faulty directive so **`http://localhost/idx`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

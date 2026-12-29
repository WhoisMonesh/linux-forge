# [SEV-2 Alert] k6 Performance Script: ing (k6)

Automated health checks flagged **k6 Performance Script: ing (k6)** (`SR115`) after a routine config audit.

- **Affected file:** `/opt/loadtest/k6/ing.js`
- **Symptom:** Service compliance verification failed because the expected setting **`http://localhost/ing`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/loadtest/k6/ing.js` and remediate the faulty directive so **`http://localhost/ing`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

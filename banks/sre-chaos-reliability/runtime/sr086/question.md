# [SEV-2 Alert] k6 Performance Script: core (k6)

Automated health checks flagged **k6 Performance Script: core (k6)** (`SR086`) after a routine config audit.

- **Affected file:** `/opt/loadtest/k6/core.js`
- **Symptom:** Service compliance verification failed because the expected setting **`http://localhost/core`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/loadtest/k6/core.js` and remediate the faulty directive so **`http://localhost/core`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

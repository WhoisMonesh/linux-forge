# [SEV-2 Alert] k6 Performance Script: bus (k6)

Automated health checks flagged **k6 Performance Script: bus (k6)** (`SR076`) after a routine config audit.

- **Affected file:** `/opt/loadtest/k6/bus.js`
- **Symptom:** Service compliance verification failed because the expected setting **`http://localhost/bus`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/loadtest/k6/bus.js` and remediate the faulty directive so **`http://localhost/bus`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

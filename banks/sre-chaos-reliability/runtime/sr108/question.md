# [SEV-2 Alert] k6 Performance Script: gw (k6)

Automated health checks flagged **k6 Performance Script: gw (k6)** (`SR108`) after a routine config audit.

- **Affected file:** `/opt/loadtest/k6/gw.js`
- **Symptom:** Service compliance verification failed because the expected setting **`http://localhost/gw`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/loadtest/k6/gw.js` and remediate the faulty directive so **`http://localhost/gw`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

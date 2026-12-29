# [SEV-2 Alert] k6 Performance Script: flow (k6)

Automated health checks flagged **k6 Performance Script: flow (k6)** (`SR101`) after a routine config audit.

- **Affected file:** `/opt/loadtest/k6/flow.js`
- **Symptom:** Service compliance verification failed because the expected setting **`http://localhost/flow`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/loadtest/k6/flow.js` and remediate the faulty directive so **`http://localhost/flow`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

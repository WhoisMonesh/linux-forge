# [SEV-2 Alert] k6 Performance Script: hook (k6)

Automated health checks flagged **k6 Performance Script: hook (k6)** (`SR110`) after a routine config audit.

- **Affected file:** `/opt/loadtest/k6/hook.js`
- **Symptom:** Service compliance verification failed because the expected setting **`http://localhost/hook`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/loadtest/k6/hook.js` and remediate the faulty directive so **`http://localhost/hook`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

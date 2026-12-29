# [SEV-2 Alert] k6 Performance Script: dns (k6)

Automated health checks flagged **k6 Performance Script: dns (k6)** (`SR091`) after a routine config audit.

- **Affected file:** `/opt/loadtest/k6/dns.js`
- **Symptom:** Service compliance verification failed because the expected setting **`http://localhost/dns`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/loadtest/k6/dns.js` and remediate the faulty directive so **`http://localhost/dns`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

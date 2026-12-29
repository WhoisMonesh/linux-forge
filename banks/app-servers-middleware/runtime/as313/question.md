# [SEV-2 Alert] Varnish Cache Backend: fraud (varnish)

Automated health checks flagged **Varnish Cache Backend: fraud (varnish)** (`AS313`) after a routine config audit.

- **Affected file:** `/etc/varnish/vcl.d/fraud.vcl`
- **Symptom:** Service compliance verification failed because the expected setting **`8813`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/varnish/vcl.d/fraud.vcl` and remediate the faulty directive so **`8813`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

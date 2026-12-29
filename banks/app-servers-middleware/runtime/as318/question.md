# [SEV-2 Alert] Varnish Cache Backend: helpdesk (varnish)

Automated health checks flagged **Varnish Cache Backend: helpdesk (varnish)** (`AS318`) after a routine config audit.

- **Affected file:** `/etc/varnish/vcl.d/helpdesk.vcl`
- **Symptom:** Service compliance verification failed because the expected setting **`8818`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/varnish/vcl.d/helpdesk.vcl` and remediate the faulty directive so **`8818`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

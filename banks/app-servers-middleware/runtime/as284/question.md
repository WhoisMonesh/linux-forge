# [SEV-2 Alert] Varnish Cache Backend: api (varnish)

Automated health checks flagged **Varnish Cache Backend: api (varnish)** (`AS284`) after a routine config audit.

- **Affected file:** `/etc/varnish/vcl.d/api.vcl`
- **Symptom:** Service compliance verification failed because the expected setting **`8784`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/varnish/vcl.d/api.vcl` and remediate the faulty directive so **`8784`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

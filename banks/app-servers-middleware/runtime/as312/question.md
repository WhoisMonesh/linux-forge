# [SEV-2 Alert] Varnish Cache Backend: forum (varnish)

Automated health checks flagged **Varnish Cache Backend: forum (varnish)** (`AS312`) after a routine config audit.

- **Affected file:** `/etc/varnish/vcl.d/forum.vcl`
- **Symptom:** Service compliance verification failed because the expected setting **`8812`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/varnish/vcl.d/forum.vcl` and remediate the faulty directive so **`8812`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

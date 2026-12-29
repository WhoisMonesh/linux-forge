# [SEV-2 Alert] Varnish Cache Backend: checkout (varnish)

Automated health checks flagged **Varnish Cache Backend: checkout (varnish)** (`AS295`) after a routine config audit.

- **Affected file:** `/etc/varnish/vcl.d/checkout.vcl`
- **Symptom:** Service compliance verification failed because the expected setting **`8795`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/varnish/vcl.d/checkout.vcl` and remediate the faulty directive so **`8795`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

# [SEV-2 Alert] Varnish Cache Backend: accounts (varnish)

Automated health checks flagged **Varnish Cache Backend: accounts (varnish)** (`AS281`) after a routine config audit.

- **Affected file:** `/etc/varnish/vcl.d/accounts.vcl`
- **Symptom:** Service compliance verification failed because the expected setting **`8781`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/varnish/vcl.d/accounts.vcl` and remediate the faulty directive so **`8781`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

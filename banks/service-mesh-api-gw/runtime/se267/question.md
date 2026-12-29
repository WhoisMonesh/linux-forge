# [SEV-2 Alert] APISIX Upstream Spec: cert (apisix)

Automated health checks flagged **APISIX Upstream Spec: cert (apisix)** (`SE267`) after a routine config audit.

- **Affected file:** `/etc/apisix/upstreams/cert.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`id: cert-up`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/apisix/upstreams/cert.yaml` and remediate the faulty directive so **`id: cert-up`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

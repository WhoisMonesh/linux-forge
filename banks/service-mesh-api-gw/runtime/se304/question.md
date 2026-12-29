# [SEV-2 Alert] APISIX Upstream Spec: key (apisix)

Automated health checks flagged **APISIX Upstream Spec: key (apisix)** (`SE304`) after a routine config audit.

- **Affected file:** `/etc/apisix/upstreams/key.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`id: key-up`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/apisix/upstreams/key.yaml` and remediate the faulty directive so **`id: key-up`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

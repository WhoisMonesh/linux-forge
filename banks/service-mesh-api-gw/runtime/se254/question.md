# [SEV-2 Alert] APISIX Upstream Spec: arch (apisix)

Automated health checks flagged **APISIX Upstream Spec: arch (apisix)** (`SE254`) after a routine config audit.

- **Affected file:** `/etc/apisix/upstreams/arch.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`id: arch-up`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/apisix/upstreams/arch.yaml` and remediate the faulty directive so **`id: arch-up`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

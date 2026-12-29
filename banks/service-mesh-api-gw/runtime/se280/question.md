# [SEV-2 Alert] APISIX Upstream Spec: etl (apisix)

Automated health checks flagged **APISIX Upstream Spec: etl (apisix)** (`SE280`) after a routine config audit.

- **Affected file:** `/etc/apisix/upstreams/etl.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`id: etl-up`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/apisix/upstreams/etl.yaml` and remediate the faulty directive so **`id: etl-up`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

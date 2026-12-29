# [SEV-2 Alert] APISIX Upstream Spec: cron (apisix)

Automated health checks flagged **APISIX Upstream Spec: cron (apisix)** (`SE274`) after a routine config audit.

- **Affected file:** `/etc/apisix/upstreams/cron.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`id: cron-up`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/apisix/upstreams/cron.yaml` and remediate the faulty directive so **`id: cron-up`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

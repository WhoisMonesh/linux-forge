# [SEV-2 Alert] APISIX Upstream Spec: job (apisix)

Automated health checks flagged **APISIX Upstream Spec: job (apisix)** (`SE303`) after a routine config audit.

- **Affected file:** `/etc/apisix/upstreams/job.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`id: job-up`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/apisix/upstreams/job.yaml` and remediate the faulty directive so **`id: job-up`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

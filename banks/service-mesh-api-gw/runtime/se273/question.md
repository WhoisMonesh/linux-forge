# [SEV-2 Alert] APISIX Upstream Spec: crm (apisix)

Automated health checks flagged **APISIX Upstream Spec: crm (apisix)** (`SE273`) after a routine config audit.

- **Affected file:** `/etc/apisix/upstreams/crm.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`id: crm-up`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/apisix/upstreams/crm.yaml` and remediate the faulty directive so **`id: crm-up`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

# [SEV-2 Alert] APISIX Upstream Spec: acct (apisix)

Automated health checks flagged **APISIX Upstream Spec: acct (apisix)** (`SE249`) after a routine config audit.

- **Affected file:** `/etc/apisix/upstreams/acct.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`id: acct-up`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/apisix/upstreams/acct.yaml` and remediate the faulty directive so **`id: acct-up`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

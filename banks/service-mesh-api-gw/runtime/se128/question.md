# [SEV-2 Alert] Envoy Cluster Config: api (envoy)

Automated health checks flagged **Envoy Cluster Config: api (envoy)** (`SE128`) after a routine config audit.

- **Affected file:** `/etc/envoy/clusters/api.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: api_cluster`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/envoy/clusters/api.yaml` and remediate the faulty directive so **`name: api_cluster`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

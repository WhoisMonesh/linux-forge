# [SEV-2 Alert] Envoy Cluster Config: data (envoy)

Automated health checks flagged **Envoy Cluster Config: data (envoy)** (`SE151`) after a routine config audit.

- **Affected file:** `/etc/envoy/clusters/data.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: data_cluster`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/envoy/clusters/data.yaml` and remediate the faulty directive so **`name: data_cluster`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

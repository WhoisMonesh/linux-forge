# [SEV-2 Alert] Envoy Cluster Config: log (envoy)

Automated health checks flagged **Envoy Cluster Config: log (envoy)** (`SE182`) after a routine config audit.

- **Affected file:** `/etc/envoy/clusters/log.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: log_cluster`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/envoy/clusters/log.yaml` and remediate the faulty directive so **`name: log_cluster`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

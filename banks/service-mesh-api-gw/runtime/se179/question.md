# [SEV-2 Alert] Envoy Cluster Config: job (envoy)

Automated health checks flagged **Envoy Cluster Config: job (envoy)** (`SE179`) after a routine config audit.

- **Affected file:** `/etc/envoy/clusters/job.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: job_cluster`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/envoy/clusters/job.yaml` and remediate the faulty directive so **`name: job_cluster`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

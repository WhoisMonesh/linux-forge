# [SEV-2 Alert] Envoy Cluster Config: img (envoy)

Automated health checks flagged **Envoy Cluster Config: img (envoy)** (`SE176`) after a routine config audit.

- **Affected file:** `/etc/envoy/clusters/img.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: img_cluster`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/envoy/clusters/img.yaml` and remediate the faulty directive so **`name: img_cluster`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

# [SEV-2 Alert] Envoy Cluster Config: core (envoy)

Automated health checks flagged **Envoy Cluster Config: core (envoy)** (`SE148`) after a routine config audit.

- **Affected file:** `/etc/envoy/clusters/core.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: core_cluster`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/envoy/clusters/core.yaml` and remediate the faulty directive so **`name: core_cluster`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

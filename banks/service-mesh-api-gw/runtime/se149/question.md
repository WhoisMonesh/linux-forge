# [SEV-2 Alert] Envoy Cluster Config: crm (envoy)

Automated health checks flagged **Envoy Cluster Config: crm (envoy)** (`SE149`) after a routine config audit.

- **Affected file:** `/etc/envoy/clusters/crm.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: crm_cluster`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/envoy/clusters/crm.yaml` and remediate the faulty directive so **`name: crm_cluster`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

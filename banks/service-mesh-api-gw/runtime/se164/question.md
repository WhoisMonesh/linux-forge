# [SEV-2 Alert] Envoy Cluster Config: form (envoy)

Automated health checks flagged **Envoy Cluster Config: form (envoy)** (`SE164`) after a routine config audit.

- **Affected file:** `/etc/envoy/clusters/form.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: form_cluster`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/envoy/clusters/form.yaml` and remediate the faulty directive so **`name: form_cluster`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

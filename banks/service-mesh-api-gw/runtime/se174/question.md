# [SEV-2 Alert] Envoy Cluster Config: iam (envoy)

Automated health checks flagged **Envoy Cluster Config: iam (envoy)** (`SE174`) after a routine config audit.

- **Affected file:** `/etc/envoy/clusters/iam.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: iam_cluster`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/envoy/clusters/iam.yaml` and remediate the faulty directive so **`name: iam_cluster`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

# [SEV-2 Alert] Envoy Cluster Config: bill (envoy)

Automated health checks flagged **Envoy Cluster Config: bill (envoy)** (`SE135`) after a routine config audit.

- **Affected file:** `/etc/envoy/clusters/bill.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: bill_cluster`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/envoy/clusters/bill.yaml` and remediate the faulty directive so **`name: bill_cluster`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

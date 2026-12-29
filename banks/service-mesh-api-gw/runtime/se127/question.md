# [SEV-2 Alert] Envoy Cluster Config: alert (envoy)

Automated health checks flagged **Envoy Cluster Config: alert (envoy)** (`SE127`) after a routine config audit.

- **Affected file:** `/etc/envoy/clusters/alert.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: alert_cluster`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/envoy/clusters/alert.yaml` and remediate the faulty directive so **`name: alert_cluster`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

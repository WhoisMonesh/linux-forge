# [SEV-2 Alert] Envoy Cluster Config: boot (envoy)

Automated health checks flagged **Envoy Cluster Config: boot (envoy)** (`SE137`) after a routine config audit.

- **Affected file:** `/etc/envoy/clusters/boot.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: boot_cluster`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/envoy/clusters/boot.yaml` and remediate the faulty directive so **`name: boot_cluster`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

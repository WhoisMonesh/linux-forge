# [SEV-2 Alert] Envoy Cluster Config: ci (envoy)

Automated health checks flagged **Envoy Cluster Config: ci (envoy)** (`SE145`) after a routine config audit.

- **Affected file:** `/etc/envoy/clusters/ci.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: ci_cluster`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/envoy/clusters/ci.yaml` and remediate the faulty directive so **`name: ci_cluster`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

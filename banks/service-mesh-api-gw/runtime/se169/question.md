# [SEV-2 Alert] Envoy Cluster Config: grpc (envoy)

Automated health checks flagged **Envoy Cluster Config: grpc (envoy)** (`SE169`) after a routine config audit.

- **Affected file:** `/etc/envoy/clusters/grpc.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: grpc_cluster`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/envoy/clusters/grpc.yaml` and remediate the faulty directive so **`name: grpc_cluster`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

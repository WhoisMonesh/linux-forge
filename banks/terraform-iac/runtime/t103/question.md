# [SEV-2 Alert] TF Security Group: gRPC Service SG

Automated health checks flagged **TF Security Group: gRPC Service SG** (`T103`) after a routine config audit.

- **Affected file:** `/opt/terraform/security/sg_grpc_50051.tf`
- **Symptom:** Service compliance verification failed because the expected setting **`from_port = 50051`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/terraform/security/sg_grpc_50051.tf` and remediate the faulty directive so **`from_port = 50051`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

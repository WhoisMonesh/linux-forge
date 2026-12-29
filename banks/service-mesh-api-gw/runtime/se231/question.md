# [SEV-2 Alert] Kong Declarative Route: grpc (kong)

Automated health checks flagged **Kong Declarative Route: grpc (kong)** (`SE231`) after a routine config audit.

- **Affected file:** `/etc/kong/routes/grpc.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: grpc-svc`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/kong/routes/grpc.yaml` and remediate the faulty directive so **`name: grpc-svc`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

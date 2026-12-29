# [SEV-2 Alert] Istio mTLS PeerAuth: auth (mtls)

Automated health checks flagged **Istio mTLS PeerAuth: auth (mtls)** (`SE069`) after a routine config audit.

- **Affected file:** `/opt/mesh/mtls/pa-auth.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: auth-strict`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/mesh/mtls/pa-auth.yaml` and remediate the faulty directive so **`name: auth-strict`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

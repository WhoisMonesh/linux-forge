# [SEV-2 Alert] Istio mTLS PeerAuth: cdn (mtls)

Automated health checks flagged **Istio mTLS PeerAuth: cdn (mtls)** (`SE080`) after a routine config audit.

- **Affected file:** `/opt/mesh/mtls/pa-cdn.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: cdn-strict`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/mesh/mtls/pa-cdn.yaml` and remediate the faulty directive so **`name: cdn-strict`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

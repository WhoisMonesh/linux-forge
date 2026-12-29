# [SEV-2 Alert] Istio mTLS PeerAuth: bak (mtls)

Automated health checks flagged **Istio mTLS PeerAuth: bak (mtls)** (`SE071`) after a routine config audit.

- **Affected file:** `/opt/mesh/mtls/pa-bak.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: bak-strict`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/mesh/mtls/pa-bak.yaml` and remediate the faulty directive so **`name: bak-strict`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

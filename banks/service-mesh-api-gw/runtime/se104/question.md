# [SEV-2 Alert] Istio mTLS PeerAuth: geo (mtls)

Automated health checks flagged **Istio mTLS PeerAuth: geo (mtls)** (`SE104`) after a routine config audit.

- **Affected file:** `/opt/mesh/mtls/pa-geo.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: geo-strict`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/mesh/mtls/pa-geo.yaml` and remediate the faulty directive so **`name: geo-strict`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

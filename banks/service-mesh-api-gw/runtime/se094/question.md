# [SEV-2 Alert] Istio mTLS PeerAuth: etl (mtls)

Automated health checks flagged **Istio mTLS PeerAuth: etl (mtls)** (`SE094`) after a routine config audit.

- **Affected file:** `/opt/mesh/mtls/pa-etl.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: etl-strict`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/mesh/mtls/pa-etl.yaml` and remediate the faulty directive so **`name: etl-strict`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

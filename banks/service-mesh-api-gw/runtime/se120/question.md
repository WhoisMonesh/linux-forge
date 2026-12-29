# [SEV-2 Alert] Istio mTLS PeerAuth: log (mtls)

Automated health checks flagged **Istio mTLS PeerAuth: log (mtls)** (`SE120`) after a routine config audit.

- **Affected file:** `/opt/mesh/mtls/pa-log.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: log-strict`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/mesh/mtls/pa-log.yaml` and remediate the faulty directive so **`name: log-strict`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

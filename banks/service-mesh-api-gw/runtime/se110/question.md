# [SEV-2 Alert] Istio mTLS PeerAuth: hook (mtls)

Automated health checks flagged **Istio mTLS PeerAuth: hook (mtls)** (`SE110`) after a routine config audit.

- **Affected file:** `/opt/mesh/mtls/pa-hook.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: hook-strict`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/mesh/mtls/pa-hook.yaml` and remediate the faulty directive so **`name: hook-strict`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

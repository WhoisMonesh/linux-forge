# [SEV-2 Alert] Istio mTLS PeerAuth: acct (mtls)

Automated health checks flagged **Istio mTLS PeerAuth: acct (mtls)** (`SE063`) after a routine config audit.

- **Affected file:** `/opt/mesh/mtls/pa-acct.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: acct-strict`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/mesh/mtls/pa-acct.yaml` and remediate the faulty directive so **`name: acct-strict`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

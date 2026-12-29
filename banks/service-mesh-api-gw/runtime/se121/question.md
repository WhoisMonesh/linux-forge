# [SEV-2 Alert] Istio mTLS PeerAuth: mail (mtls)

Automated health checks flagged **Istio mTLS PeerAuth: mail (mtls)** (`SE121`) after a routine config audit.

- **Affected file:** `/opt/mesh/mtls/pa-mail.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: mail-strict`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/mesh/mtls/pa-mail.yaml` and remediate the faulty directive so **`name: mail-strict`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

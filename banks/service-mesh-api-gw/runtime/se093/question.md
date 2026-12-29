# [SEV-2 Alert] Istio mTLS PeerAuth: edge (mtls)

Automated health checks flagged **Istio mTLS PeerAuth: edge (mtls)** (`SE093`) after a routine config audit.

- **Affected file:** `/opt/mesh/mtls/pa-edge.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: edge-strict`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/mesh/mtls/pa-edge.yaml` and remediate the faulty directive so **`name: edge-strict`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

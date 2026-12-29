# [On-Call Handoff] Istio mTLS PeerAuth: ha (mtls)

Previous on-call escalated **Istio mTLS PeerAuth: ha (mtls)** (`SE109`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/mesh/mtls/pa-ha.yaml`
- **Goal:** Ensure **`name: ha-strict`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/mesh/mtls/pa-ha.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

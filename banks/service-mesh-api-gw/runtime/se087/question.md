# [On-Call Handoff] Istio mTLS PeerAuth: crm (mtls)

Previous on-call escalated **Istio mTLS PeerAuth: crm (mtls)** (`SE087`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/mesh/mtls/pa-crm.yaml`
- **Goal:** Ensure **`name: crm-strict`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/mesh/mtls/pa-crm.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

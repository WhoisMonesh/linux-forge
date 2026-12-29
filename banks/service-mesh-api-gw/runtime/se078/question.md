# [On-Call Handoff] Istio mTLS PeerAuth: calc (mtls)

Previous on-call escalated **Istio mTLS PeerAuth: calc (mtls)** (`SE078`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/mesh/mtls/pa-calc.yaml`
- **Goal:** Ensure **`name: calc-strict`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/mesh/mtls/pa-calc.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

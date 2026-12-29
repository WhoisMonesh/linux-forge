# [On-Call Handoff] Istio mTLS PeerAuth: bus (mtls)

Previous on-call escalated **Istio mTLS PeerAuth: bus (mtls)** (`SE076`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/mesh/mtls/pa-bus.yaml`
- **Goal:** Ensure **`name: bus-strict`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/mesh/mtls/pa-bus.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

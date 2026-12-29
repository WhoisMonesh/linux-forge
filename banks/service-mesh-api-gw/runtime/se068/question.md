# [On-Call Handoff] Istio mTLS PeerAuth: arch (mtls)

Previous on-call escalated **Istio mTLS PeerAuth: arch (mtls)** (`SE068`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/mesh/mtls/pa-arch.yaml`
- **Goal:** Ensure **`name: arch-strict`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/mesh/mtls/pa-arch.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

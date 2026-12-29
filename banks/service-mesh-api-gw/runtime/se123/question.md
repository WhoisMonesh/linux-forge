# [On-Call Handoff] Istio mTLS PeerAuth: mesh (mtls)

Previous on-call escalated **Istio mTLS PeerAuth: mesh (mtls)** (`SE123`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/mesh/mtls/pa-mesh.yaml`
- **Goal:** Ensure **`name: mesh-strict`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/mesh/mtls/pa-mesh.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

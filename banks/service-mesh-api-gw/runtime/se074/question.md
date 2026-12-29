# [On-Call Handoff] Istio mTLS PeerAuth: blob (mtls)

Previous on-call escalated **Istio mTLS PeerAuth: blob (mtls)** (`SE074`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/mesh/mtls/pa-blob.yaml`
- **Goal:** Ensure **`name: blob-strict`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/mesh/mtls/pa-blob.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

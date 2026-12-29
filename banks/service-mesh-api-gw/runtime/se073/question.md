# [On-Call Handoff] Istio mTLS PeerAuth: bill (mtls)

Previous on-call escalated **Istio mTLS PeerAuth: bill (mtls)** (`SE073`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/mesh/mtls/pa-bill.yaml`
- **Goal:** Ensure **`name: bill-strict`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/mesh/mtls/pa-bill.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

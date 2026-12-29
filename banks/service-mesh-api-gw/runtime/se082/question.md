# [On-Call Handoff] Istio mTLS PeerAuth: chat (mtls)

Previous on-call escalated **Istio mTLS PeerAuth: chat (mtls)** (`SE082`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/mesh/mtls/pa-chat.yaml`
- **Goal:** Ensure **`name: chat-strict`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/mesh/mtls/pa-chat.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

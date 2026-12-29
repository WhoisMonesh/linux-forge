# [On-Call Handoff] Istio VirtualService: chat (istio)

Previous on-call escalated **Istio VirtualService: chat (istio)** (`SE020`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/mesh/istio/vs-chat.yaml`
- **Goal:** Ensure **`chat.svc.cluster.local`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/mesh/istio/vs-chat.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

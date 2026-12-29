# [On-Call Handoff] Istio VirtualService: edge (istio)

Previous on-call escalated **Istio VirtualService: edge (istio)** (`SE031`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/mesh/istio/vs-edge.yaml`
- **Goal:** Ensure **`edge.svc.cluster.local`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/mesh/istio/vs-edge.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

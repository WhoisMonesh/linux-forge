# [On-Call Handoff] Istio VirtualService: api (istio)

Previous on-call escalated **Istio VirtualService: api (istio)** (`SE004`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/mesh/istio/vs-api.yaml`
- **Goal:** Ensure **`api.svc.cluster.local`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/mesh/istio/vs-api.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

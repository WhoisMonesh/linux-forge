# [On-Call Handoff] Istio VirtualService: geo (istio)

Previous on-call escalated **Istio VirtualService: geo (istio)** (`SE042`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/mesh/istio/vs-geo.yaml`
- **Goal:** Ensure **`geo.svc.cluster.local`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/mesh/istio/vs-geo.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

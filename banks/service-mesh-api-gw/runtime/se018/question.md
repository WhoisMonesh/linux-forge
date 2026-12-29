# [On-Call Handoff] Istio VirtualService: cdn (istio)

Previous on-call escalated **Istio VirtualService: cdn (istio)** (`SE018`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/mesh/istio/vs-cdn.yaml`
- **Goal:** Ensure **`cdn.svc.cluster.local`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/mesh/istio/vs-cdn.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

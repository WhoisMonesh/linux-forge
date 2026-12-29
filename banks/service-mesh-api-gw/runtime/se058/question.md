# [On-Call Handoff] Istio VirtualService: log (istio)

Previous on-call escalated **Istio VirtualService: log (istio)** (`SE058`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/mesh/istio/vs-log.yaml`
- **Goal:** Ensure **`log.svc.cluster.local`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/mesh/istio/vs-log.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

# [On-Call Handoff] Istio VirtualService: file (istio)

Previous on-call escalated **Istio VirtualService: file (istio)** (`SE036`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/mesh/istio/vs-file.yaml`
- **Goal:** Ensure **`file.svc.cluster.local`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/mesh/istio/vs-file.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

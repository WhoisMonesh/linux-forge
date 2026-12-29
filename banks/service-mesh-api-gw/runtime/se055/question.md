# [On-Call Handoff] Istio VirtualService: job (istio)

Previous on-call escalated **Istio VirtualService: job (istio)** (`SE055`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/mesh/istio/vs-job.yaml`
- **Goal:** Ensure **`job.svc.cluster.local`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/mesh/istio/vs-job.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

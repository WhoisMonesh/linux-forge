# [On-Call Handoff] K8s DaemonSet: node-exp-ds

Previous on-call escalated **K8s DaemonSet: node-exp-ds** (`C070`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/k8s/daemonset-node-exp-ds.yaml`
- **Goal:** Ensure **`kind: DaemonSet`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/k8s/daemonset-node-exp-ds.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

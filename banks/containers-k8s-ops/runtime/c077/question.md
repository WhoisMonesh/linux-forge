# [On-Call Handoff] K8s RoleBinding: bind-reader

Previous on-call escalated **K8s RoleBinding: bind-reader** (`C077`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/k8s/rolebinding-bind-reader.yaml`
- **Goal:** Ensure **`kind: RoleBinding`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/k8s/rolebinding-bind-reader.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

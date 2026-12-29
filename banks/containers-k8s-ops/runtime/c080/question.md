# [On-Call Handoff] K8s PersistentVolumeClaim: data-pvc

Previous on-call escalated **K8s PersistentVolumeClaim: data-pvc** (`C080`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/k8s/persistentvolumeclaim-data-pvc.yaml`
- **Goal:** Ensure **`kind: PersistentVolumeClaim`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/k8s/persistentvolumeclaim-data-pvc.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

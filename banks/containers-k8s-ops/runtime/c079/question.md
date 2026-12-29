# [On-Call Handoff] K8s PodDisruptionBudget: api-pdb

Previous on-call escalated **K8s PodDisruptionBudget: api-pdb** (`C079`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/k8s/poddisruptionbudget-api-pdb.yaml`
- **Goal:** Ensure **`kind: PodDisruptionBudget`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/k8s/poddisruptionbudget-api-pdb.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

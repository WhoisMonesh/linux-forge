# [On-Call Handoff] Azure ARM/Bicep Storage Spec for matrix

Previous on-call escalated **Azure ARM/Bicep Storage Spec for matrix** (`CL226`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/cloud/azure/matrix.bicep`
- **Goal:** Ensure **`stgmatrixlf`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/cloud/azure/matrix.bicep` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

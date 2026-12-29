# [On-Call Handoff] Azure ARM/Bicep Storage Spec for apex

Previous on-call escalated **Azure ARM/Bicep Storage Spec for apex** (`CL189`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/cloud/azure/apex.bicep`
- **Goal:** Ensure **`stgapexlf`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/cloud/azure/apex.bicep` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

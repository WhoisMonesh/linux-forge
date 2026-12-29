# [On-Call Handoff] Azure ARM/Bicep Storage Spec for granite

Previous on-call escalated **Azure ARM/Bicep Storage Spec for granite** (`CL212`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/cloud/azure/granite.bicep`
- **Goal:** Ensure **`stggranitelf`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/cloud/azure/granite.bicep` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

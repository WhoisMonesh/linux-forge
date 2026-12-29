# [On-Call Handoff] Azure ARM/Bicep Storage Spec for forge

Previous on-call escalated **Azure ARM/Bicep Storage Spec for forge** (`CL208`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/cloud/azure/forge.bicep`
- **Goal:** Ensure **`stgforgelf`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/cloud/azure/forge.bicep` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

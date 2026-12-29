# [On-Call Handoff] Azure ARM/Bicep Storage Spec for helix

Previous on-call escalated **Azure ARM/Bicep Storage Spec for helix** (`CL214`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/cloud/azure/helix.bicep`
- **Goal:** Ensure **`stghelixlf`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/cloud/azure/helix.bicep` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

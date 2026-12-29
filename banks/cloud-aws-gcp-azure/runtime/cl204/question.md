# [On-Call Handoff] Azure ARM/Bicep Storage Spec for ember

Previous on-call escalated **Azure ARM/Bicep Storage Spec for ember** (`CL204`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/cloud/azure/ember.bicep`
- **Goal:** Ensure **`stgemberlf`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/cloud/azure/ember.bicep` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

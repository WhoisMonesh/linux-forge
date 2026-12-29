# [On-Call Handoff] Azure ARM/Bicep Storage Spec for bridge

Previous on-call escalated **Azure ARM/Bicep Storage Spec for bridge** (`CL192`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/cloud/azure/bridge.bicep`
- **Goal:** Ensure **`stgbridgelf`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/cloud/azure/bridge.bicep` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

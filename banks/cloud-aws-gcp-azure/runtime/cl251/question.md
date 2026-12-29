# [On-Call Handoff] Cloud-Init Bootstrap User-Data for beacon

Previous on-call escalated **Cloud-Init Bootstrap User-Data for beacon** (`CL251`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/cloud/cloud-init/beacon.yaml`
- **Goal:** Ensure **`hostname: beacon-node`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/cloud/cloud-init/beacon.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

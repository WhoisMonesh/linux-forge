# [On-Call Handoff] Cloud-Init Bootstrap User-Data for orbit

Previous on-call escalated **Cloud-Init Bootstrap User-Data for orbit** (`CL297`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/cloud/cloud-init/orbit.yaml`
- **Goal:** Ensure **`hostname: orbit-node`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/cloud/cloud-init/orbit.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

# [On-Call Handoff] Cloud-Init Bootstrap User-Data for origin

Previous on-call escalated **Cloud-Init Bootstrap User-Data for origin** (`CL298`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/cloud/cloud-init/origin.yaml`
- **Goal:** Ensure **`hostname: origin-node`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/cloud/cloud-init/origin.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

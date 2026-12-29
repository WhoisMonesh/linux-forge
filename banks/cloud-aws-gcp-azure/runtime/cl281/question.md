# [On-Call Handoff] Cloud-Init Bootstrap User-Data for lantern

Previous on-call escalated **Cloud-Init Bootstrap User-Data for lantern** (`CL281`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/cloud/cloud-init/lantern.yaml`
- **Goal:** Ensure **`hostname: lantern-node`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/cloud/cloud-init/lantern.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

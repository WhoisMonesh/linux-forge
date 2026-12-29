# [On-Call Handoff] Cloud-Init Bootstrap User-Data for meadow

Previous on-call escalated **Cloud-Init Bootstrap User-Data for meadow** (`CL287`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/cloud/cloud-init/meadow.yaml`
- **Goal:** Ensure **`hostname: meadow-node`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/cloud/cloud-init/meadow.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

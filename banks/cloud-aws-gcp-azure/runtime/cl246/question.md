# [On-Call Handoff] Cloud-Init Bootstrap User-Data for zeta

Previous on-call escalated **Cloud-Init Bootstrap User-Data for zeta** (`CL246`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/cloud/cloud-init/zeta.yaml`
- **Goal:** Ensure **`hostname: zeta-node`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/cloud/cloud-init/zeta.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

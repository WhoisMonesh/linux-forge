# [On-Call Handoff] Cloud-Init Bootstrap User-Data for mesh

Previous on-call escalated **Cloud-Init Bootstrap User-Data for mesh** (`CL289`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/cloud/cloud-init/mesh.yaml`
- **Goal:** Ensure **`hostname: mesh-node`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/cloud/cloud-init/mesh.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

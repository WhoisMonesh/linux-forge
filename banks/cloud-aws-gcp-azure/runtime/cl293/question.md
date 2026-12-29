# [On-Call Handoff] Cloud-Init Bootstrap User-Data for node

Previous on-call escalated **Cloud-Init Bootstrap User-Data for node** (`CL293`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/cloud/cloud-init/node.yaml`
- **Goal:** Ensure **`hostname: node-node`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/cloud/cloud-init/node.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

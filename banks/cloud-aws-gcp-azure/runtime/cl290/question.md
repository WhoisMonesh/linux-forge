# [On-Call Handoff] Cloud-Init Bootstrap User-Data for meteor

Previous on-call escalated **Cloud-Init Bootstrap User-Data for meteor** (`CL290`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/cloud/cloud-init/meteor.yaml`
- **Goal:** Ensure **`hostname: meteor-node`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/cloud/cloud-init/meteor.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

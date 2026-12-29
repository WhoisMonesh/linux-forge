# [On-Call Handoff] KEDA ScaledObject: file (keda)

Previous on-call escalated **KEDA ScaledObject: file (keda)** (`FI160`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/keda/file.yaml`
- **Goal:** Ensure **`name: file-scale`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/keda/file.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

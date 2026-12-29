# [On-Call Handoff] KEDA ScaledObject: fw (keda)

Previous on-call escalated **KEDA ScaledObject: fw (keda)** (`FI165`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/keda/fw.yaml`
- **Goal:** Ensure **`name: fw-scale`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/keda/fw.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

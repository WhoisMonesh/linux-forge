# [On-Call Handoff] KEDA ScaledObject: cms (keda)

Previous on-call escalated **KEDA ScaledObject: cms (keda)** (`FI147`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/keda/cms.yaml`
- **Goal:** Ensure **`name: cms-scale`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/keda/cms.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

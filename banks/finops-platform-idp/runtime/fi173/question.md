# [On-Call Handoff] KEDA ScaledObject: hr (keda)

Previous on-call escalated **KEDA ScaledObject: hr (keda)** (`FI173`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/keda/hr.yaml`
- **Goal:** Ensure **`name: hr-scale`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/keda/hr.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

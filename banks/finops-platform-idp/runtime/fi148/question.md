# [On-Call Handoff] KEDA ScaledObject: core (keda)

Previous on-call escalated **KEDA ScaledObject: core (keda)** (`FI148`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/keda/core.yaml`
- **Goal:** Ensure **`name: core-scale`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/keda/core.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

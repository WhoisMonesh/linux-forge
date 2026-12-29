# [On-Call Handoff] KEDA ScaledObject: api (keda)

Previous on-call escalated **KEDA ScaledObject: api (keda)** (`FI128`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/keda/api.yaml`
- **Goal:** Ensure **`name: api-scale`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/keda/api.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

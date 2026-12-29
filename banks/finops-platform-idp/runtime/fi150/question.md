# [On-Call Handoff] KEDA ScaledObject: cron (keda)

Previous on-call escalated **KEDA ScaledObject: cron (keda)** (`FI150`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/keda/cron.yaml`
- **Goal:** Ensure **`name: cron-scale`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/keda/cron.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

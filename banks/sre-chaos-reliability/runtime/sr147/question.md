# [On-Call Handoff] Error Budget Policy: cms (slo)

Previous on-call escalated **Error Budget Policy: cms (slo)** (`SR147`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/sre/budgets/cms.yaml`
- **Goal:** Ensure **`service: cms`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/sre/budgets/cms.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

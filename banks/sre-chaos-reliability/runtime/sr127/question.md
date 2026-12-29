# [On-Call Handoff] Error Budget Policy: alert (slo)

Previous on-call escalated **Error Budget Policy: alert (slo)** (`SR127`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/sre/budgets/alert.yaml`
- **Goal:** Ensure **`service: alert`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/sre/budgets/alert.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

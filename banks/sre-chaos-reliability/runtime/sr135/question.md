# [On-Call Handoff] Error Budget Policy: bill (slo)

Previous on-call escalated **Error Budget Policy: bill (slo)** (`SR135`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/sre/budgets/bill.yaml`
- **Goal:** Ensure **`service: bill`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/sre/budgets/bill.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

# [On-Call Handoff] Error Budget Policy: adm (slo)

Previous on-call escalated **Error Budget Policy: adm (slo)** (`SR126`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/sre/budgets/adm.yaml`
- **Goal:** Ensure **`service: adm`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/sre/budgets/adm.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

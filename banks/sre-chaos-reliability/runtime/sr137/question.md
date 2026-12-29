# [On-Call Handoff] Error Budget Policy: boot (slo)

Previous on-call escalated **Error Budget Policy: boot (slo)** (`SR137`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/sre/budgets/boot.yaml`
- **Goal:** Ensure **`service: boot`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/sre/budgets/boot.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

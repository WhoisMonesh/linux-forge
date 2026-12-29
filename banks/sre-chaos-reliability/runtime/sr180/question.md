# [On-Call Handoff] Error Budget Policy: key (slo)

Previous on-call escalated **Error Budget Policy: key (slo)** (`SR180`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/sre/budgets/key.yaml`
- **Goal:** Ensure **`service: key`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/sre/budgets/key.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

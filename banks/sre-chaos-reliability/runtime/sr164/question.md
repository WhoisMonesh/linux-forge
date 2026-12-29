# [On-Call Handoff] Error Budget Policy: form (slo)

Previous on-call escalated **Error Budget Policy: form (slo)** (`SR164`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/sre/budgets/form.yaml`
- **Goal:** Ensure **`service: form`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/sre/budgets/form.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

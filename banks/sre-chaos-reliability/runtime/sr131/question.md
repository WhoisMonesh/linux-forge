# [On-Call Handoff] Error Budget Policy: auth (slo)

Previous on-call escalated **Error Budget Policy: auth (slo)** (`SR131`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/sre/budgets/auth.yaml`
- **Goal:** Ensure **`service: auth`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/sre/budgets/auth.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

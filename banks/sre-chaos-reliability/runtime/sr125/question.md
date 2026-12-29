# [On-Call Handoff] Error Budget Policy: acct (slo)

Previous on-call escalated **Error Budget Policy: acct (slo)** (`SR125`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/sre/budgets/acct.yaml`
- **Goal:** Ensure **`service: acct`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/sre/budgets/acct.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

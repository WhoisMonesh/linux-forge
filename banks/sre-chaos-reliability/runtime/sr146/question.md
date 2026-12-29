# [On-Call Handoff] Error Budget Policy: cli (slo)

Previous on-call escalated **Error Budget Policy: cli (slo)** (`SR146`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/sre/budgets/cli.yaml`
- **Goal:** Ensure **`service: cli`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/sre/budgets/cli.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

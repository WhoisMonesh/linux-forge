# [On-Call Handoff] Error Budget Policy: kiosk (slo)

Previous on-call escalated **Error Budget Policy: kiosk (slo)** (`SR181`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/sre/budgets/kiosk.yaml`
- **Goal:** Ensure **`service: kiosk`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/sre/budgets/kiosk.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

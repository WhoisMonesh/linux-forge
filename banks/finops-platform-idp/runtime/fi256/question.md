# [On-Call Handoff] FinOps Budget Policy: auto (finops)

Previous on-call escalated **FinOps Budget Policy: auto (finops)** (`FI256`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/finops/auto.yaml`
- **Goal:** Ensure **`team: auto`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/finops/auto.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

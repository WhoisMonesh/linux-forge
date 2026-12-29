# [On-Call Handoff] FinOps Budget Policy: cms (finops)

Previous on-call escalated **FinOps Budget Policy: cms (finops)** (`FI271`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/finops/cms.yaml`
- **Goal:** Ensure **`team: cms`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/finops/cms.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

# [On-Call Handoff] FinOps Budget Policy: ha (finops)

Previous on-call escalated **FinOps Budget Policy: ha (finops)** (`FI295`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/finops/ha.yaml`
- **Goal:** Ensure **`team: ha`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/finops/ha.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

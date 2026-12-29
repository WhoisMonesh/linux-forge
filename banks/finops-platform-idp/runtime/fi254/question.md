# [On-Call Handoff] FinOps Budget Policy: arch (finops)

Previous on-call escalated **FinOps Budget Policy: arch (finops)** (`FI254`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/finops/arch.yaml`
- **Goal:** Ensure **`team: arch`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/finops/arch.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

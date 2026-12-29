# [On-Call Handoff] FinOps Budget Policy: idx (finops)

Previous on-call escalated **FinOps Budget Policy: idx (finops)** (`FI299`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/finops/idx.yaml`
- **Goal:** Ensure **`team: idx`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/finops/idx.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

# [On-Call Handoff] FinOps Budget Policy: ci (finops)

Previous on-call escalated **FinOps Budget Policy: ci (finops)** (`FI269`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/finops/ci.yaml`
- **Goal:** Ensure **`team: ci`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/finops/ci.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

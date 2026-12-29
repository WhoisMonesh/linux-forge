# [On-Call Handoff] FinOps Budget Policy: cli (finops)

Previous on-call escalated **FinOps Budget Policy: cli (finops)** (`FI270`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/finops/cli.yaml`
- **Goal:** Ensure **`team: cli`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/finops/cli.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

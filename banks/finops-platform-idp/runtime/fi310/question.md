# [On-Call Handoff] FinOps Budget Policy: meta (finops)

Previous on-call escalated **FinOps Budget Policy: meta (finops)** (`FI310`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/finops/meta.yaml`
- **Goal:** Ensure **`team: meta`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/finops/meta.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

# [On-Call Handoff] FinOps Budget Policy: evt (finops)

Previous on-call escalated **FinOps Budget Policy: evt (finops)** (`FI281`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/finops/evt.yaml`
- **Goal:** Ensure **`team: evt`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/finops/evt.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

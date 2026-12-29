# [On-Call Handoff] FinOps Budget Policy: mail (finops)

Previous on-call escalated **FinOps Budget Policy: mail (finops)** (`FI307`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/finops/mail.yaml`
- **Goal:** Ensure **`team: mail`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/finops/mail.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

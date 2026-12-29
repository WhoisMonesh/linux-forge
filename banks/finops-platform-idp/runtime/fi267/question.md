# [On-Call Handoff] FinOps Budget Policy: cert (finops)

Previous on-call escalated **FinOps Budget Policy: cert (finops)** (`FI267`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/finops/cert.yaml`
- **Goal:** Ensure **`team: cert`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/finops/cert.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

# [On-Call Handoff] Crossplane Resource Claim: iam (xplane)

Previous on-call escalated **Crossplane Resource Claim: iam (xplane)** (`FI112`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/crossplane/iam.yaml`
- **Goal:** Ensure **`name: iam-db`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/crossplane/iam.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
